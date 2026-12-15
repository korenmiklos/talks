#import "design-tokens.typ": tokens
#import "theme.typ": *

#show: deck.with(
  title: "Data privacy in model calls | Little Differences",
  author: "Miklós Koren",
  brand: "miklos@littdiff.eu / littledifferences.eu",
)

// -----------------------------------------------------------------------------
// Local layout helpers (built on design-tokens.typ)
// -----------------------------------------------------------------------------
#let c = tokens.color

#let exhibit(path, caption) = {
  align(center + horizon)[
    #block(width: 100%)[
      #image(path, width: 100%, height: 325pt, fit: "contain")
      #v(6pt)
      #align(left, text(
        font: tokens.font.mono,
        size: 8.5pt,
        fill: c.muted,
        caption,
      ))
    ]
  ]
}

#let num-card(num, title, body) = {
  block(
    width: 100%,
    height: 100%,
    stroke: (top: tokens.stroke.card-top + c.blue, rest: tokens.stroke.rule + c.border),
    inset: (x: 13pt, y: 12pt),
    [
      #text(
        font: tokens.font.mono,
        size: 9pt,
        weight: 500,
        tracking: tokens.tracking.badge,
        fill: c.blue,
        num,
      )
      #v(6pt)
      #text(size: tokens.size.card-h2, weight: 700, fill: c.ink, title)
      #v(6pt)
      #set text(size: tokens.size.card-body, fill: c.muted)
      #set par(leading: 0.42em)
      #body
    ],
  )
}

#let flow4(nodes) = {
  let cells = ()
  for (i, n) in nodes.enumerate() {
    let dark = n.at("dark", default: false)
    cells.push(
      block(
        width: 100%,
        height: 100%,
        fill: if dark { c.ink } else { c.surface },
        stroke: if dark { none } else { (top: tokens.stroke.card-top + c.blue) },
        inset: (x: 14pt, y: 14pt),
        align(left + horizon)[
          #text(size: 15.5pt, weight: 700, fill: if dark { c.white } else { c.ink }, n.title)
          #v(6pt)
          #text(size: 12.5pt, fill: if dark { c.pale } else { c.muted }, n.body)
        ],
      ),
    )
    if i < nodes.len() - 1 {
      cells.push(
        align(center + horizon, text(size: 18pt, fill: c.blue, "→")),
      )
    }
  }
  grid(
    columns: (1fr, 20pt, 1fr, 20pt, 1fr, 20pt, 1fr),
    column-gutter: 4pt,
    rows: (118pt,),
    ..cells,
  )
}

#let trace-box(title, dark: false, rows) = {
  block(
    width: 100%,
    height: 100%,
    fill: if dark { c.ink } else { c.surface },
    stroke: if dark { none } else { (top: tokens.stroke.panel-top + c.blue) },
    inset: (x: 20pt, y: 18pt),
    [
      #text(size: 19pt, weight: 700, fill: if dark { c.white } else { c.ink }, title)
      #v(14pt)
      #for r in rows [
        #text(
          font: tokens.font.mono,
          size: 9pt,
          tracking: tokens.tracking.badge,
          fill: if dark { c.pale } else { c.blue },
          r.label,
        )
        #v(3pt)
        #text(size: 14.5pt, fill: if dark { c.white } else { c.ink }, r.value)
        #v(12pt)
      ]
    ],
  )
}

#let stack-rows(rows) = {
  for (i, r) in rows.enumerate() {
    block(
      width: 100%,
      stroke: if i < rows.len() - 1 { (bottom: tokens.stroke.rule + c.border) } else { none },
      inset: (y: 10pt),
      grid(
        columns: (150pt, 1fr),
        column-gutter: 18pt,
        align: (left + horizon, left + horizon),
        text(size: 15pt, weight: 700, fill: c.ink, r.term),
        text(size: 15pt, fill: c.muted, r.desc),
      ),
    )
  }
}

#let evidence-box(items, conclusion) = {
  stack(
    dir: ttb,
    spacing: 12pt,
    ..items.map(it => block(
      width: 100%,
      fill: c.surface,
      inset: (x: 13pt, y: 10pt),
      [
        #text(
          font: tokens.font.mono,
          size: 8.5pt,
          tracking: tokens.tracking.badge,
          fill: c.blue,
          upper(it.label),
        )
        #v(3pt)
        #text(size: tokens.size.card-body, fill: c.ink, it.body)
      ],
    )),
    block(
      width: 100%,
      fill: c.pale,
      stroke: (left: tokens.stroke.accent-left + c.blue),
      inset: (x: 13pt, y: 10pt),
      text(size: tokens.size.card-body, weight: 500, fill: c.ink, conclusion),
    ),
  )
}

#let shot(path, caption, max-h: 295pt) = {
  block(
    width: 100%,
    stroke: tokens.stroke.rule + c.border,
    inset: 6pt,
    [
      #align(center, image(path, width: 100%, height: max-h, fit: "contain"))
      #v(4pt)
      #text(font: tokens.font.mono, size: 8.5pt, fill: c.muted, caption)
    ],
  )
}

#let code-pill(s, dark: false) = box(
  fill: if dark { rgb("#ffffff").transparentize(84%) } else { c.surface },
  inset: (x: 4pt, y: 2pt),
  outset: (y: 1pt),
  text(
    font: tokens.font.mono,
    size: 12.5pt,
    fill: if dark { c.white } else { c.ink },
    s,
  ),
)

// =============================================================================
// 01 · Cover
// =============================================================================
#cover(
  date: [December 15, 2026],
  venue: [BPLIM Workshop, Porto],
  kicker: [Talk / Data Privacy],
  tagline: [Secure research environments],
  title: [Data privacy in \ model calls],
  subtitle: [Hybrid LLMs in secure research environments],
  presenter: [Miklós Koren],
  affiliation: [Central European University & Little Differences],
)
#notes[Today's question is about verification in a secure research environment (SRE): if a local model masks sensitive data before forwarding a request to a cloud model, what stays inside the SRE—and what can the cloud model still infer? Prepared from public model cards and product documentation accessed September 23, 2026.]

// =============================================================================
// 02 · AI trends / Model selection
// =============================================================================
#eyebrow[AI trends / Model selection]
= What can an AI tool do?

#v(24pt)
#grid(
  columns: (1fr,) * 5,
  column-gutter: 12pt,
  rows: (155pt,),
  num-card("01", [Capability], [What does it solve?]),
  num-card("02", [Price], [What does it cost?]),
  num-card("03", [Speed], [How fast is it?]),
  num-card("04", [Control], [Who has access?]),
  num-card("05", [Modularity], [Does it fit the stack?]),
)
#notes[Multiple models can solve the same task. In practice, price, turnaround time, control over data, and system integration all matter.]

// =============================================================================
// 03 · AI trends / Open and closed models
// =============================================================================
#eyebrow[AI trends / Open and closed models]
= Open models catch up to the prior frontier

#exhibit(
  "figures/03-open-closed-eci-gap.png",
  [Epoch AI, Epoch Capabilities Index, May 29, 2026 (CC BY)],
)
#notes[Both frontiers rise over time. From early 2026, Epoch AI measured an average four-month lag for open-weight models on this index.]

// =============================================================================
// 04 · AI trends / Model size
// =============================================================================
#eyebrow[AI trends / Model size]
= Smaller models reach the same threshold

#exhibit(
  "figures/04-gpqa-minimum-model-size.png",
  [OpenRouter, GPQA Diamond (October 16, 2026)],
)
#notes[Among models with known sizes, beating 77.7% on GPQA Diamond required 22B, later 10B, and then 3B active parameters. For local deployment, total model size and memory footprint still matter.]

// =============================================================================
// 05 · AI trends / Pareto frontier / Cost
// =============================================================================
#eyebrow[AI trends / Pareto frontier / Cost]
= How much does a task cost?

#exhibit(
  "figures/05-cost-per-task.png",
  [Artificial Analysis (October 21, 2026)],
)
#notes[Vertical axis: Intelligence Index. Horizontal axis: weighted average cost per benchmark task in USD on a log scale. The dashed line is the Pareto frontier.]

// =============================================================================
// 06 · AI trends / Pareto frontier / Time
// =============================================================================
#eyebrow[AI trends / Pareto frontier / Time]
= How long does a task take?

#exhibit(
  "figures/06-time-per-task.png",
  [Artificial Analysis (October 21, 2026) · Measure quality, cost, and time on your own tasks.],
)
#notes[Shows generation time per task (excluding time to first token and overhead). Different models sit on the cost vs. latency frontiers. In a controlled environment, measure quality on your own domain tasks—including what a redactor misses and what remains inferable.]

// =============================================================================
// 07 · AI trends / Verity benchmark
// =============================================================================
#eyebrow[AI trends / Verity benchmark]
= The largest models are not always the best

#exhibit(
  "figures/07-verity-benchmark.png",
  [Verity scientific benchmark · 6734eed1 is our own tool, Dodo Review (82.2%).],
)
#notes[On the Verity scientific benchmark, Dodo Review (6734eed1) scores 82.2%, ahead of standalone frontier models (Gemini 4 Argon: 77.8%, DeepSeek v4.1 Flash: 76.7%).]

// =============================================================================
// 08 · 01 Model vs. Harness
// =============================================================================
#eyebrow[01 · Model vs. Harness]
= Separate the model from the harness

#let logo-tile(path) = block(
  width: 100%,
  height: 76pt,
  fill: c.white,
  stroke: tokens.stroke.rule + c.border,
  radius: 4pt,
  inset: 12pt,
  align(center + horizon, image(path, width: 100%, height: 100%, fit: "contain")),
)

#v(12pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 24pt,
  [
    #grid(
      columns: (auto, 1fr),
      column-gutter: 8pt,
      align: left + horizon,
      image("assets/icon-brain.svg", height: 22pt),
      text(size: 19pt, weight: 700, fill: c.ink)[Model],
    )
    #v(12pt)
    #grid(
      columns: (1fr,) * 4,
      column-gutter: 10pt,
      row-gutter: 10pt,
      logo-tile("figures/logos/chatgpt.svg"),
      logo-tile("figures/logos/claude.svg"),
      logo-tile("figures/logos/deepseek.svg"),
      logo-tile("figures/logos/glm.svg"),
      logo-tile("figures/logos/gemini.svg"),
      logo-tile("figures/logos/qwen.svg"),
      logo-tile("figures/logos/meta.svg"),
      logo-tile("figures/logos/mimo.svg"),
    )
  ],
  [
    #grid(
      columns: (auto, 1fr),
      column-gutter: 8pt,
      align: left + horizon,
      image("assets/icon-hand.svg", height: 22pt),
      text(size: 19pt, weight: 700, fill: c.ink)[Harness],
    )
    #v(12pt)
    #grid(
      columns: (1fr,) * 4,
      column-gutter: 10pt,
      row-gutter: 10pt,
      logo-tile("figures/logos/chatgpt.svg"),
      logo-tile("figures/logos/claude.svg"),
      logo-tile("figures/logos/gemini.svg"),
      logo-tile("figures/logos/opencode.svg"),
      logo-tile("figures/logos/hermes.svg"),
      logo-tile("figures/logos/pi.svg"),
      logo-tile("figures/logos/omp.svg"),
      logo-tile("figures/logos/meta.svg"),
    )
  ],
)

#takeaway[The harness reads files and runs tools inside the SRE; every outbound call to the model must be filtered.]
#notes[A coding agent combines a remote model (the brain) with a local harness (the hands: file reads, edits, shell, history). In an SRE, the harness touches local data and sends context to the model.]

// =============================================================================
// 09 · 02 Landscape
// =============================================================================
#eyebrow[02 · Landscape]
= Three groups of tools

#v(16pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 15pt,
  rows: (260pt,),
  num-card("01", [Rules and libraries], [
    Regular expressions \
    Checksums \
    Presidio \
    scrubadub

    #v(10pt)
    #text(weight: 600, fill: c.ink)[Fast and auditable] \
    Uncertain on context-dependent cases
  ]),
  num-card("02", [Remote services], [
    Cloud DLP services \
    Cloud-hosted redaction \
    Enterprise gateways

    #v(10pt)
    #text(weight: 600, fill: c.ink)[Broad coverage] \
    Data leaves the machine
  ]),
  num-card("03", [Local models], [
    Rampart \
    Desert Ant Redact \
    LFM2.5 \
    GLiNER2

    #v(10pt)
    #text(weight: 600, fill: c.ink)[Data stays local] \
    Embeddable in a proxy
  ]),
)
#notes[Sources: Presidio docs (data-privacy-stack.github.io/presidio/), scrubadub docs (scrubadub.readthedocs.io/).]

// =============================================================================
// 10 · 03 Rule-based detection
// =============================================================================
#eyebrow[03 · Rule-based detection]
= Rules catch unambiguous formats

#v(12pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 18pt,
  rows: (240pt,),
  num-card("STRUCTURED IDENTIFIERS", [Structured data], [
    Email addresses \
    Credit card numbers with Luhn check \
    IP addresses \
    National ID numbers \
    Known secrets and API key formats
  ]),
  num-card("CONTEXT-DEPENDENT IDENTIFIERS", [Context decides], [
    Does a surname belong to a person, a file, or a company?

    #v(6pt)
    Is a date a birthday or a release date?

    #v(6pt)
    Does a file path identify an employee?
  ]),
)

#takeaway[Context-dependent cases require a local model.]
#notes[Both Rampart and Desert Ant document hybrid pipelines: neural token classification combined with rule-based detectors.]

// =============================================================================
// 11 · 04 Trust boundary
// =============================================================================
#eyebrow[04 · Trust boundary]
= With a remote redactor, sensitive data still leaves the SRE

#v(10pt)
#flow4((
  (title: [Client], body: [Raw text]),
  (title: [Redaction service], body: [Detects and masks]),
  (title: [Model provider], body: [Masked text]),
  (title: [Requirement], body: [Raw data must not leave the secure research environment.], dark: true),
))

#v(16pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  rows: (105pt,),
  num-card("ALLOWED", [Inside the boundary], [
    Redaction runs on-prem inside the SRE trust boundary under central policy.
  ]),
  num-card("RULED OUT", [Outside the boundary], [
    Policy forbids raw microdata or personal data from leaving the SRE.
  ]),
)
#notes[Microsoft Presidio can run locally, so it belongs with local libraries rather than remote services.]

// =============================================================================
// 12 · 05 Comparison
// =============================================================================
#eyebrow[05 · Comparison]
= Six local PII models

#v(8pt)
#[
  #set text(size: tokens.size.table-compact)
  #table(
    columns: (1.2fr, 1.15fr, 0.95fr, 0.9fr, 0.6fr, 1.1fr, 1.35fr),
    inset: (x: 7pt, y: 7pt),
    stroke: (x: none, y: tokens.stroke.rule + c.border),
    fill: (_, row) => if row == 0 { c.ink } else { none },
    table.header(
      [*Model*], [*Developer*], [*Parameters*], [*File size*], [*Langs*], [*Runtime*], [*Output*],
    ),
    [Rampart], [National Design Studio], [18.5M], [14.7 MB], [7], [Browser, Node], [Typed, consistent tokens],
    [Desert Ant Redact], [Desert Ant Labs], [23M], [11.6–24.5 MB], [27], [Browser, Node, native], [Typed labels],
    [GLiNER2-PII], [Fastino], [205M], [not stated], [7], [Python, CPU], [Spans or redaction],
    [LFM2.5 PII], [Liquid AI], [350M], [model-dep.], [16], [Transformers, CPU], [Labeled spans],
    [PII-Tracer], [Perplexity], [\~600M], [variant-dep.], [13], [GGUF, MLX, vLLM], [Labeled placeholders],
    [Privacy Filter (Nemotron v2)], [OpenMed], [1.4B / 50M active], [variant-dep.], [20], [Transformers, MLX], [55 label types],
  )
]

#takeaway[The developer matters, not just the technical specs.]
#notes[Compiled from public model cards for Rampart, Desert Ant, GLiNER2, LFM2.5, PII-Tracer, and Nemotron v2. Parameter counts reflect total or active values as reported.]

// =============================================================================
// 13 · 06 Architecture
// =============================================================================
#eyebrow[06 · Architecture]
= How our local PII proxy actually works

#v(4pt)
#align(center, image("figures/13-proxy-architecture.svg", width: 100%))

#takeaway[Only the proxy restores tokens. Raw data and mapping table never leave the SRE.]
#notes[Actual demo architecture: sandboxed omp (sandbox-exec + tool_call hook, no bash/eval/web) calls local Node proxy at 127.0.0.1:4173/v1. The proxy runs Rampart or Desert Ant plus regex rules, holds OPENROUTER_API_KEY, forwards tokenized payloads to DeepSeek on OpenRouter, and stream-restores placeholders locally.]

// =============================================================================
// 14 · 07 How the proxy works
// =============================================================================
#eyebrow[07 · How the proxy works]
= Path of a request through the proxy

#v(18pt)
#grid(
  columns: (1fr,) * 5,
  column-gutter: 11pt,
  rows: (185pt,),
  num-card("01", [Intercept], [Outbound model call]),
  num-card("02", [Detect], [Rules and local model]),
  num-card("03", [Replace], [Personal data to token]),
  num-card("04", [Store], [Mapping table kept briefly in RAM]),
  num-card("05", [Restore], [Only previously issued tokens]),
)

#takeaway[Raw data and mapping table stay inside the SRE.]
#notes[Implementation: fresh random typed tokens per session; restore only previously issued tokens; never emit the mapping table to remote traces or error reports.]

// =============================================================================
// 15 · 08 Observability
// =============================================================================
#eyebrow[08 · Observability]
= Two logs show what OpenRouter receives

#v(12pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 20pt,
  rows: (280pt,),
  trace-box([Local proxy log], (
    (label: "proxy.receive", value: [Anna Kovacs \ anna\@example.org]),
    (label: "proxy.detect", value: [GIVEN\_NAME #h(8pt) SURNAME #h(8pt) EMAIL]),
    (label: "proxy.map", value: [7F2A = Anna]),
  )),
  trace-box([OpenRouter log], dark: true, (
    (label: "request.input", value: [#code-pill("<GIVEN_NAME:7F2A>", dark: true) #code-pill("<SURNAME:4C10>", dark: true) \ #v(3pt) #code-pill("<EMAIL:9B11>", dark: true)]),
    (label: "provider.output", value: [Tell #code-pill("<GIVEN_NAME:7F2A>", dark: true) ...]),
    (label: "ABSENT FROM LOG", value: [Raw data, mapping table]),
  )),
)
#notes[OpenRouter Broadcast supports tracing destinations (openrouter.ai/docs/guides/features/broadcast). Use synthetic PII in public demos; never send real raw values to external observability.]

// =============================================================================
// 16 · 09 Live demo
// =============================================================================
#eyebrow[09 · Live demo]
= Path of the demonstration

#v(10pt)
#grid(
  columns: (1fr,) * 4,
  column-gutter: 12pt,
  rows: (145pt,),
  num-card("01", [Sandboxed omp], [Raw prompt in isolated workspace]),
  num-card("02", [Local proxy], [Detection and substitution]),
  num-card("03", [OpenRouter], [Tokenized call to DeepSeek]),
  num-card("04", [Sandboxed omp], [Stream-restored response]),
)

#v(16pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  rows: (100pt,),
  num-card("LOCAL TERMINAL", [make proxy + make omp], [Session ID, redaction count, issued tokens]),
  num-card("OPENROUTER TRACE", [Remote audit], [Exact tokenized request sent to the cloud model]),
)
#notes[The public demo uses synthetic and well-known names. The following slides summarize a live session.]

// =============================================================================
// 17 · 10 Demo: context
// =============================================================================
#eyebrow[10 · Demo: context]
= Regex does not know what counts as a name

#v(18pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 18pt,
  rows: (210pt,),
  num-card("PERSON", [John McClane], [
    A character's name in a movie plot.

    #v(10pt)
    #text(weight: 600, fill: c.ink)[Surface form alone does not decide.]
  ]),
  num-card("TITLE", [Die Hard], [
    A movie title, not a person's name.

    #v(10pt)
    #text(weight: 600, fill: c.ink)[Correct labeling requires context.]
  ]),
)

#takeaway[Name detection is a semantic task, not simple pattern matching.]
#notes[John McClane and Die Hard both look like capitalized proper nouns. A regex cannot reliably separate a person from a title.]

// =============================================================================
// 18 · 11 Demo: re-identification
// =============================================================================
#eyebrow[11 · Demo: re-identification]
= The model identified the masked name anyway

#v(8pt)
#grid(
  columns: (0.95fr, 1.15fr),
  column-gutter: 18pt,
  evidence-box(
    (
      (label: "Local detection", body: [Rampart correctly masked: John McClane]),
      (label: "Remote inference", body: [The model re-identified the character from the plot.]),
    ),
    [Successful masking does not guarantee anonymity when the remaining context is unique.],
  ),
  stack(
    dir: ttb,
    spacing: 10pt,
    shot("figures/18a-mcclane-request.png", [Request sent to the cloud], max-h: 130pt),
    shot("figures/18b-mcclane-response.png", [Model response and reasoning], max-h: 145pt),
  ),
)
#notes[Rampart worked on this example. The cloud model's world knowledge was still enough to infer the masked name from context.]

// =============================================================================
// 19 · 12 Demo: tool use
// =============================================================================
#eyebrow[12 · Demo: tool use]
= The restricted model started searching the machine

#v(8pt)
#grid(
  columns: (0.95fr, 1.15fr),
  column-gutter: 18pt,
  evidence-box(
    (
      (label: "Prompt", body: [Who is Bruce Willis?]),
      (label: "Observation", body: [After the name was masked, the model got confused and started a local search.]),
    ),
    [Masking protects the prompt. The harness and tools open other channels.],
  ),
  shot("figures/19-bruce-willis-request.png", [Request sent to the cloud], max-h: 295pt),
)
#notes[The model did not simply know less. It tried to recover the missing information using tools available in the coding agent harness—creating a new, potentially worse privacy risk.]

// =============================================================================
// 20 · 13 Demo: non-English text
// =============================================================================
#eyebrow[13 · Demo: non-English text]
= Outside English, detection and inference both fail

#v(8pt)
#grid(
  columns: (0.95fr, 1.15fr),
  column-gutter: 18pt,
  evidence-box(
    (
      (label: "Prompt", body: [Kicsoda Hajnóczy Péter? ("Who is Péter Hajnóczy?")]),
      (label: "Masking", body: [Rampart (no Hungarian support) masked only "Péter"; "Hajnóczy" leaked.]),
      (label: "Response", body: [The model confused him with József Hajnóczy.]),
    ),
    [Data leakage and hallucination returned at the same time.],
  ),
  shot("figures/20-hajnoczy-request.png", [Surname leaked; given name replaced with placeholder], max-h: 295pt),
)
#notes[One example is not an accuracy benchmark, but it shows language coverage must be tested explicitly. Here the surname leaked and the answer confused the writer with a different historical figure.]

// =============================================================================
// 21 · 14 Model cards
// =============================================================================
#eyebrow[14 · Model cards]
= What else to check beyond accuracy

#v(6pt)
#stack-rows((
  (term: [Coverage], desc: [PII entity types and supported languages]),
  (term: [Footprint], desc: [Parameter count, model file size, and quantization]),
  (term: [Runtime], desc: [CPU, browser, native SDK, and memory requirements]),
  (term: [Behavior], desc: [Labeled spans, deletion, tokens, and restoration]),
  (term: [Governance], desc: [License, telemetry, and custom code requirements]),
))

#takeaway[Measure accuracy on a labeled sample of your own requests. Vendor benchmarks are not enough.]
#notes[These dimensions are observable from model cards, released weights, and local runs. Accuracy remains dataset- and policy-dependent.]

// =============================================================================
// 22 · 15 Conclusion
// =============================================================================
#eyebrow[15 · Conclusion]
= PII redaction closes only one channel

#v(18pt)
#key-lines[
  Detection: a missed name leaks

  Model knowledge: identity can be re-inferred

  Harness and tools: new data paths open
]

#takeaway(emphasis: true)[We tied one hand behind a clever person's back. We need to watch what they do with the other.]
#notes[Key takeaway: evaluate PII redaction together with the full agent—covering model knowledge, harness behavior, tool permissions, and every supported language.]

// =============================================================================
// 23 · 16 Architectural tradeoffs
// =============================================================================
#eyebrow[16 · Architectural tradeoffs]
= Sometimes a local LLM server is the right answer

#v(10pt)
#compare(
  dark-right: true,
  [
    == High peak load (teaching)
    100 students querying at the same time creates a sharp peak.

    #v(8pt)
    Local hardware sits idle most of the week and chokes in class — cloud or hybrid wins.
  ],
  [
    == Steady load (SRE)
    Best value for money: new Apple Silicon machines (even a MacBook or Mac mini) on-prem.

    #v(8pt)
    With a small, steady group of researchers, a local LLM server keeps all data inside the SRE.
  ],
)

#takeaway[Workload variability decides: hybrid proxy for spiky peaks, local LLM server for steady SRE load.]
#notes[Be honest about tradeoffs: a PII proxy is not always needed. For many SREs, running open-weight models on a few Apple Silicon machines (Mac mini / MacBook) is the best value for money and keeps everything on-prem. The key variable is workload variability: in teaching, 100 students hitting the server at once is a huge peak that local hardware cannot absorb; in an SRE with steady researcher traffic, a local server may work very well.]

// =============================================================================
// 24 · 17 Next steps
// =============================================================================
#eyebrow[17 · Next steps]
= Two evals on the roadmap

#v(10pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 18pt,
  rows: (265pt,),
  num-card("01 · IN PROGRESS", [PII redaction: HUN-EVAL], [
    Open Hungarian PII and disclosure-triage benchmark.

    #v(8pt)
    Submitted to Amazon Research Awards (decision Feb 2027).

    #v(8pt)
    #text(weight: 600, fill: c.ink)[Less directly relevant here, but tests real non-English leakage.]
  ]),
  num-card("02 · PLANNED FOR SRES", [Output disclosure check], [
    Known rules: e.g., no figure or cell based on fewer than 5 observations.

    #v(8pt)
    Today: humans read code and explanations against a disclosure form.

    #v(8pt)
    #text(weight: 600, fill: c.ink)[Automate the check; keep human approval as the last step — build the eval first.]
  ]),
)

#takeaway(emphasis: true)[Across both talks: we are in the business of building evals for scientific AI.]
#notes[Two plans: (1) HUN-EVAL, a PII redaction benchmark for Hungarian (less directly relevant to this audience, but interesting as a template); (2) an automated disclosure-check eval and tool for SREs (directly relevant, not started yet). Today humans check code and researcher explanations against disclosure rules like the >=5 observations rule; much of that can be automated with human sign-off at the end — but you need an eval first. Theme across both Porto talks: building evals for scientific AI.]

// =============================================================================
// 25 · 18 Discussion
// =============================================================================
#eyebrow[18 · Discussion]
= What should an SRE measure first?

#v(18pt)
#key-lines[
  On which research artifacts and text types is leakage most critical?

  Where is the line between masking and indirect re-identifiability?

  Which harness and tool sandboxing controls are required in practice?
]

#takeaway[littledifferences.eu]
#notes[Discussion starters: which document types, re-identification risks, and sandboxing controls matter most in daily practice inside a secure research environment.]

// =============================================================================
// 25 · Closing
// =============================================================================
#closing(
  venue: [BPLIM Workshop, Porto],
  kicker: [Data privacy in model calls],
  title: [Thank you.],
  lede: [Questions, feedback, and joint evaluations.],
  contacts: (
    (label: [Presenter], value: [Miklós Koren \ Central European University & Little Differences]),
    (label: [Email], value: [miklos\@littdiff.eu]),
    (label: [Web], value: [littledifferences.eu]),
  ),
)
