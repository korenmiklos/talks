import { existsSync, realpathSync } from "node:fs";
import { dirname, isAbsolute, relative, resolve } from "node:path";

const ALLOWED_ROOT = realpathSync(process.env.OMP_SANDBOX_ROOT || process.cwd());
const ALLOWED_TOOLS = new Set(["read", "write", "edit", "grep", "glob", "todo", "ask"]);

function isInsideRoot(targetRealPath) {
  const rel = relative(ALLOWED_ROOT, targetRealPath);
  return rel === "" || (!rel.startsWith("..") && !isAbsolute(rel));
}

function resolveWithExistingAncestor(candidatePath) {
  let current = candidatePath;
  const tail = [];
  while (!existsSync(current)) {
    const parent = dirname(current);
    if (parent === current) break;
    tail.unshift(current.slice(parent.length).replace(/^\/+/, ""));
    current = parent;
  }
  const realBase = existsSync(current) ? realpathSync(current) : current;
  return tail.length ? resolve(realBase, ...tail) : realBase;
}

function stripReadSelector(raw) {
  if (existsSync(resolve(ALLOWED_ROOT, raw))) return raw;
  return raw.replace(/(?::(?:raw|\d[\d,+-]*|-\d+))+$/i, "");
}

function stripGlobPrefix(raw) {
  const idx = raw.search(/[*?[{]/);
  if (idx === -1) return raw;
  const prefix = raw.slice(0, idx);
  if (!prefix) return ".";
  return prefix.endsWith("/") ? prefix : dirname(prefix);
}

function checkPath(raw, { allowGlob = false, allowSelector = false } = {}) {
  if (typeof raw !== "string" || !raw.trim()) return null;
  const trimmed = raw.trim();
  if (/^[a-zA-Z][a-zA-Z0-9+.-]*:\/\//.test(trimmed)) {
    return `Access denied: URI "${trimmed}" is not allowed outside proxy/`;
  }
  if (trimmed === "~" || trimmed.startsWith("~/")) {
    return `Access denied: home path "${trimmed}" is outside proxy/`;
  }

  let cleaned = trimmed;
  if (allowSelector) cleaned = stripReadSelector(cleaned);
  if (allowGlob) {
    // Reject any literal ".." segment in globs even after wildcards
    if (cleaned.split(/[\\/]/).includes("..")) {
      const resolvedDirect = resolve(ALLOWED_ROOT, cleaned);
      if (!isInsideRoot(resolvedDirect)) {
        return `Access denied: "${trimmed}" escapes proxy/`;
      }
    }
    cleaned = stripGlobPrefix(cleaned);
  }

  const candidate = resolve(ALLOWED_ROOT, cleaned);
  if (!isInsideRoot(candidate)) {
    return `Access denied: "${trimmed}" resolves outside proxy/`;
  }
  const real = resolveWithExistingAncestor(candidate);
  if (!isInsideRoot(real)) {
    return `Access denied: "${trimmed}" resolves via symlink outside proxy/`;
  }
  return null;
}

function validateToolCall(toolName, input = {}) {
  if (!ALLOWED_TOOLS.has(toolName)) {
    return `Access denied: tool "${toolName}" is disabled in proxy-only sandbox mode`;
  }

  if (toolName === "read") {
    if (input.rev) {
      return `Access denied: reading git revisions is disabled in proxy-only sandbox mode`;
    }
    return checkPath(input.path ?? "", { allowSelector: true }) ??
      (!input.path ? `Access denied: missing path` : null);
  }

  if (toolName === "write") {
    return checkPath(input.path ?? "") ??
      (!input.path ? `Access denied: missing path` : null);
  }

  if (toolName === "edit") {
    const text = String(input.input ?? "");
    const matches = [...text.matchAll(/^@@:open[ \t]+(.+)$/gm)];
    if (matches.length === 0) {
      return `Access denied: edit input missing @@:open <path> header`;
    }
    for (const m of matches) {
      const err = checkPath(m[1]);
      if (err) return err;
    }
    return null;
  }

  if (toolName === "grep") {
    if (!input.path) return null;
    for (const part of String(input.path).split(";")) {
      const p = part.trim();
      if (!p || p.startsWith("!")) continue;
      const err = checkPath(p, { allowGlob: true, allowSelector: true });
      if (err) return err;
    }
    return null;
  }

  if (toolName === "glob") {
    if (!input.path) return null;
    for (const part of String(input.path).split(";")) {
      const p = part.trim();
      if (!p) continue;
      // Handle space-separated globs like "*.ts *.md"
      for (const token of p.split(/\s+/)) {
        const err = checkPath(token, { allowGlob: true });
        if (err) return err;
      }
    }
    return null;
  }

  return null;
}

export default function proxySandbox(pi) {
  pi.on("tool_call", async (event) => {
    const reason = validateToolCall(event.toolName, event.input);
    if (reason) {
      return { block: true, reason };
    }
  });
}
