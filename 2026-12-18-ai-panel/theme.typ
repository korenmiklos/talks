// Little Differences presentation theme
// Separates visual design, layout rules, and show rules from slide content.

#import "design-tokens.typ": tokens

// -----------------------------------------------------------------------------
// Internal state & counters
// -----------------------------------------------------------------------------
#let _glyph-counter = counter("ld-glyph")
#let _eyebrow-state = state("ld-eyebrow", none)
#let _brand-state = state("ld-brand", "")

// -----------------------------------------------------------------------------
// Brand "i" and "e" glyph variation (cycles through 5 variants across H1s)
// -----------------------------------------------------------------------------
#let _style-glyph(ch, idx) = {
  if idx == 0 {
    text(font: tokens.font.serif, style: "italic", weight: 400, kerning: false, ch)
  } else if idx == 1 {
    text(font: tokens.font.mono, style: "normal", weight: 400, size: 0.94em, kerning: false, ch)
  } else if idx == 2 {
    text(font: tokens.font.sans, style: "italic", weight: 400, kerning: false, ch)
  } else if idx == 3 {
    text(font: tokens.font.serif, style: "normal", weight: 400, kerning: false, ch)
  } else {
    text(font: tokens.font.mono, style: "italic", weight: 400, size: 0.94em, kerning: false, ch)
  }
}

#let apply-brand-glyphs(body) = {
  show regex("[ei]"): ch => {
    _glyph-counter.step()
    context _style-glyph(ch, calc.rem(_glyph-counter.get().first() - 1, 5))
  }
  body
}

// -----------------------------------------------------------------------------
// Automatic section-aware slide numbering (Main / Backup / References)
// -----------------------------------------------------------------------------
#let _pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }

#let _slide-number() = context {
  let p = here().page()
  let total = counter(page).final().first()
  let b-q = query(<ld-part-backup>)
  let r-q = query(<ld-part-references>)
  let b-start = if b-q.len() > 0 { b-q.first().location().page() } else { total + 1 }
  let r-start = if r-q.len() > 0 { r-q.first().location().page() } else { total + 1 }

  if p < b-start and p < r-start {
    let main-total = calc.min(b-start, r-start) - 1
    _pad2(p) + " / " + _pad2(main-total)
  } else if p < r-start {
    let backup-total = r-start - b-start
    "Backup " + str(p - b-start + 1) + " / " + str(backup-total)
  } else {
    let ref-total = total - r-start + 1
    "References " + str(p - r-start + 1) + " / " + str(ref-total)
  }
}

#let _render-footer(dark: false) = context {
  let c = tokens.color
  let fg = if dark { c.pale } else { c.muted }
  let rule = if dark { c.dark-rule } else { c.border }

  block(
    width: 100%,
    stroke: (top: tokens.stroke.rule + rule),
    inset: (top: 9.75pt),
    {
      set text(
        font: tokens.font.mono,
        size: tokens.size.footer,
        weight: 400,
        tracking: tokens.tracking.mono,
        fill: fg,
      )
      grid(
        columns: (1fr, auto),
        align: (left, right),
        _brand-state.get(),
        _slide-number(),
      )
    },
  )
}

#let _render-header() = context {
  let eye = _eyebrow-state.get()
  grid(
    columns: (auto, 1fr),
    align: (left + horizon, right + horizon),
    image(tokens.asset.avatar, height: tokens.asset.avatar-height),
    if eye != none {
      text(
        font: tokens.font.mono,
        size: tokens.size.eyebrow,
        weight: 400,
        tracking: tokens.tracking.mono,
        fill: tokens.color.muted,
        upper(eye),
      )
    },
  )
}

// -----------------------------------------------------------------------------
// Section markers, metadata & speaker notes
// -----------------------------------------------------------------------------
#let eyebrow(body) = {
  pagebreak(weak: true)
  _eyebrow-state.update(body)
}

#let begin-backup = {
  pagebreak(weak: true)
  [#metadata("backup") <ld-part-backup>]
}

#let begin-references = {
  pagebreak(weak: true)
  [#metadata("references") <ld-part-references>]
}

// Speaker notes preserved in source, hidden in slide PDF
#let notes(body) = none

// -----------------------------------------------------------------------------
// Invariant / takeaway strip pinned above the slide footer
// -----------------------------------------------------------------------------
#let takeaway(emphasis: false, body) = {
  let c = tokens.color
  v(1fr)
  if emphasis {
    block(
      width: 100%,
      fill: c.blue,
      inset: (x: tokens.space.invariant-conclusion-x, y: tokens.space.invariant-conclusion-y),
      above: 12pt,
      below: 0pt,
      text(
        font: tokens.font.serif,
        style: "italic",
        weight: 400,
        size: tokens.size.invariant-conclusion,
        fill: c.white,
        body,
      ),
    )
  } else {
    block(
      width: 100%,
      fill: c.pale,
      inset: (x: tokens.space.invariant-x, y: tokens.space.invariant-y),
      above: 12pt,
      below: 0pt,
      text(
        font: tokens.font.sans,
        weight: 500,
        size: tokens.size.invariant,
        fill: c.ink,
        body,
      ),
    )
  }
}

// -----------------------------------------------------------------------------
// Full-bleed Cover & Closing slides
// -----------------------------------------------------------------------------
#let cover(
  date: [],
  venue: [],
  kicker: [],
  tagline: [],
  title: [],
  subtitle: [],
  presenter: [],
  affiliation: [],
) = {
  let c = tokens.color
  page(
    width: tokens.page.width,
    height: tokens.page.height,
    fill: c.blue,
    margin: (
      top: tokens.page.cover-pad-top,
      bottom: tokens.page.pad-bottom,
      x: tokens.page.pad-x,
    ),
    header: none,
    footer: none,
  )[
    // Scoped cover H1 show rule (retains brand e/i glyph variations)
    #show heading.where(level: 1): it => {
      set text(
        font: tokens.font.sans,
        size: tokens.size.cover-h1,
        weight: 400,
        tracking: tokens.tracking.display,
        fill: c.white,
      )
      set par(leading: 0.24em)
      block(above: 0pt, below: 0pt, apply-brand-glyphs(it.body))
    }

    #grid(
      rows: (1fr, auto),
      row-gutter: 9pt,
      block(
        width: 100%,
        height: 100%,
        inset: (bottom: 15pt),
        grid(
          columns: (0.82fr, 1.18fr),
          column-gutter: 39pt,
          // Left column
          stack(
            dir: ttb,
            text(
              font: tokens.font.mono,
              size: tokens.size.kicker,
              tracking: tokens.tracking.mono,
              fill: c.pale,
              par(leading: 0.45em)[#date \ #venue],
            ),
            v(1fr),
            image(tokens.asset.wordmark, width: tokens.asset.cover-logo-width),
            v(1fr),
            text(
              font: tokens.font.mono,
              size: tokens.size.kicker,
              tracking: tokens.tracking.mono,
              fill: c.pale,
              upper(tagline),
            ),
          ),
          // Right column
          stack(
            dir: ttb,
            text(
              font: tokens.font.mono,
              size: tokens.size.kicker,
              tracking: tokens.tracking.mono,
              fill: c.pale,
              upper(kicker),
            ),
            v(1fr),
            {
              heading(level: 1, title)
              v(16.5pt)
              text(
                font: tokens.font.serif,
                style: "italic",
                weight: 400,
                size: tokens.size.lede,
                fill: c.pale,
                par(leading: 0.42em, subtitle),
              )
            },
            v(1fr),
            stack(
              spacing: 4pt,
              text(size: tokens.size.presenter, fill: c.white, presenter),
              text(size: tokens.size.presenter-sub, fill: c.pale, affiliation),
            ),
          ),
        ),
      ),
      _render-footer(dark: true),
    )
  ]
}

#let closing(
  venue: [],
  kicker: [],
  title: [],
  lede: [],
  contacts: (),
) = {
  let c = tokens.color
  page(
    width: tokens.page.width,
    height: tokens.page.height,
    fill: c.blue,
    margin: (
      top: tokens.page.cover-pad-top,
      bottom: tokens.page.pad-bottom,
      x: tokens.page.pad-x,
    ),
    header: none,
    footer: none,
  )[
    #show heading.where(level: 1): it => {
      set text(
        font: tokens.font.sans,
        size: tokens.size.closing-h1,
        weight: 400,
        tracking: tokens.tracking.display,
        fill: c.white,
      )
      set par(leading: 0.22em)
      block(above: 0pt, below: 0pt, apply-brand-glyphs(it.body))
    }

    #grid(
      rows: (auto, 1fr, auto),
      row-gutter: 9pt,
      // Top logo + venue bar
      grid(
        columns: (auto, 1fr),
        align: (left + horizon, right + horizon),
        image(tokens.asset.wordmark, width: tokens.asset.closing-logo-width),
        text(
          font: tokens.font.mono,
          size: tokens.size.kicker,
          tracking: tokens.tracking.mono,
          fill: c.pale,
          upper(venue),
        ),
      ),
      // Centered closing hero + contacts
      align(left + horizon, {
        text(
          font: tokens.font.mono,
          size: tokens.size.kicker,
          tracking: tokens.tracking.mono,
          fill: c.pale,
          upper(kicker),
        )
        v(12pt)
        heading(level: 1, title)
        v(16.5pt)
        text(
          font: tokens.font.serif,
          style: "italic",
          weight: 400,
          size: tokens.size.lede,
          fill: c.pale,
          lede,
        )
        v(37.5pt)
        grid(
          columns: (1fr,) * contacts.len(),
          column-gutter: 27pt,
          align: left + top,
          ..contacts.map(item => stack(
            spacing: 6pt,
            text(
              font: tokens.font.mono,
              size: tokens.size.contact-label,
              tracking: tokens.tracking.mono,
              fill: c.pale,
              upper(item.label),
            ),
            text(
              size: tokens.size.contact-value,
              fill: c.white,
              par(leading: 0.45em, item.value),
            ),
          )),
        )
      }),
      _render-footer(dark: true),
    )
  ]
}

// -----------------------------------------------------------------------------
// Semantic layout components (used sparingly where markup has no native form)
// -----------------------------------------------------------------------------

// Equal-height card grid (2, 3, or 4 columns). Cards use native `== Heading`.
#let cards(columns: 3, ..items) = {
  let c = tokens.color
  let gap = if columns == 2 { tokens.space.grid-2 }
    else if columns == 4 { tokens.space.grid-4 }
    else { tokens.space.grid-3 }

  grid(
    columns: (1fr,) * columns,
    column-gutter: gap,
    row-gutter: gap,
    align: left + top,
    fill: c.surface,
    stroke: (top: tokens.stroke.card-top + c.blue),
    inset: (x: tokens.space.card-inset-x, y: tokens.space.card-inset-y),
    ..items.pos().map(body => {
      show heading.where(level: 2): it => block(
        above: 0pt,
        below: 7.5pt,
        text(
          size: tokens.size.card-h2,
          weight: 500,
          tracking: tokens.tracking.h2,
          fill: c.blue,
          it.body,
        ),
      )
      set text(size: tokens.size.card-body, fill: c.muted)
      set par(leading: 0.42em)
      body
    }),
  )
}

// Bottom note inside a comparison panel
#let sub-note(body) = {
  v(14pt)
  text(size: tokens.size.sub-note, body)
}

// Two-column comparison panels (light surface or dark royal blue)
#let compare(first, second, dark-right: false) = {
  let c = tokens.color
  let cell-body(body, dark: false) = {
    let fg = if dark { c.white } else { c.ink }
    let h-fg = if dark { c.white } else { c.blue }
    let sub-fg = if dark { c.pale } else { c.muted }
    show heading.where(level: 2): it => block(
      above: 0pt,
      below: 10.5pt,
      text(
        size: tokens.size.panel-h2,
        weight: 500,
        tracking: tokens.tracking.h2,
        fill: h-fg,
        it.body,
      ),
    )
    show text.where(size: tokens.size.sub-note): set text(fill: sub-fg)
    set text(size: tokens.size.panel-body, fill: fg)
    set par(leading: 0.45em)
    body
  }

  grid(
    columns: (1fr, 1fr),
    column-gutter: tokens.space.compare,
    align: left + top,
    inset: (x: tokens.space.panel-inset-x, y: tokens.space.panel-inset-y),
    grid.cell(
      fill: c.surface,
      stroke: (top: tokens.stroke.panel-top + c.blue),
      cell-body(first, dark: false),
    ),
    grid.cell(
      fill: if dark-right { c.blue } else { c.surface },
      stroke: if dark-right { none } else { (top: tokens.stroke.panel-top + c.blue) },
      cell-body(second, dark: dark-right),
    ),
  )
}

// 3-node horizontal flow diagram with blue arrows and highlighted center node
#let flow(start, middle, end) = {
  let c = tokens.color
  let node(body, local: false) = block(
    width: 100%,
    height: 157.5pt,
    fill: if local { c.blue } else { c.surface },
    stroke: if local { none } else { (top: tokens.stroke.card-top + c.blue) },
    inset: (x: 15pt, y: 16.5pt),
    align(left + horizon, {
      show heading.where(level: 2): it => block(
        above: 0pt,
        below: 7.5pt,
        text(
          size: tokens.size.card-h2,
          weight: 500,
          tracking: tokens.tracking.h2,
          fill: if local { c.white } else { c.blue },
          it.body,
        ),
      )
      set text(size: tokens.size.flow-body, fill: if local { c.white } else { c.muted })
      set par(leading: 0.4em)
      body
    }),
  )
  let arrow = align(center + horizon, text(
    font: tokens.font.mono,
    size: tokens.size.arrow,
    fill: c.blue,
    "→",
  ))

  grid(
    columns: (1fr, 28.5pt, 1.15fr, 28.5pt, 1fr),
    column-gutter: 6pt,
    node(start),
    arrow,
    node(middle, local: true),
    arrow,
    node(end),
  )
}

// Split visual layout (chart on left, stacked side boxes on right)
#let split-visual(visual, ..side-items) = {
  let c = tokens.color
  grid(
    columns: (1.35fr, 0.85fr),
    column-gutter: 24pt,
    align: (left + horizon, left + horizon),
    visual,
    stack(
      spacing: 13.5pt,
      ..side-items.pos().map(body => block(
        width: 100%,
        fill: c.surface,
        stroke: (top: tokens.stroke.card-top + c.blue),
        inset: (x: 16.5pt, y: 15pt),
        {
          show heading.where(level: 2): it => block(
            above: 0pt,
            below: 6pt,
            text(
              size: tokens.size.side-h2,
              weight: 500,
              tracking: tokens.tracking.h2,
              fill: c.blue,
              it.body,
            ),
          )
          set text(size: tokens.size.side-body, fill: c.muted)
          set par(leading: 0.42em)
          body
        },
      )),
    ),
  )
}

// Big stat cards + proportional verdict strip (Verity benchmark overview)
#let stats(..items) = {
  let c = tokens.color
  let list = items.pos()
  grid(
    columns: (1fr,) * list.len(),
    column-gutter: tokens.space.grid-2,
    align: left + top,
    fill: c.surface,
    stroke: (top: tokens.stroke.panel-top + c.blue),
    inset: (x: 16.5pt, y: 18pt),
    ..list.map(item => stack(
      spacing: 10.5pt,
      text(
        size: tokens.size.stat-val-4,
        weight: 500,
        tracking: tokens.tracking.stat,
        fill: c.blue,
        item.value,
      ),
      text(
        size: tokens.size.stat-lbl,
        fill: c.muted,
        par(leading: 0.4em, item.label),
      ),
    )),
  )
}

#let verdict-strip(pass: 53, fail: 30, uncertain: 13) = {
  let c = tokens.color
  let pill(val, lbl, fill: c.blue, fg: c.white, border: none) = block(
    width: 100%,
    fill: fill,
    stroke: border,
    inset: (x: 13.5pt, y: 10.5pt),
    grid(
      columns: (auto, 1fr),
      align: (left + bottom, right + bottom),
      text(size: tokens.size.verdict-num, weight: 500, tracking: -0.04em, fill: fg, str(val)),
      text(font: tokens.font.mono, size: tokens.size.verdict-lbl, tracking: tokens.tracking.mono, fill: fg, upper(lbl)),
    ),
  )

  v(16.5pt)
  grid(
    columns: (pass * 1fr, fail * 1fr, uncertain * 1fr),
    column-gutter: 7.5pt,
    pill(pass, "pass", fill: c.blue, fg: c.white),
    pill(fail, "fail", fill: c.ink, fg: c.white),
    pill(uncertain, "uncertain", fill: c.surface, fg: c.ink, border: tokens.stroke.rule + c.border),
  )
}

// Verdict badge
#let badge(kind) = {
  let c = tokens.color
  let k = upper(kind)
  let (bg, fg) = if k == "PASS" { (c.blue, c.white) }
    else if k == "FAIL" { (c.fail, c.white) }
    else { (c.pale, c.ink) }
  box(
    fill: bg,
    inset: (x: 6.75pt, y: 2.5pt),
    text(
      font: tokens.font.mono,
      size: tokens.size.badge,
      tracking: tokens.tracking.badge,
      fill: fg,
      k,
    ),
  )
}

// Dark evidence code card with header, verdict badge, and highlighted line
#let evidence-code(meta: [], verdict: "FAIL", highlight: none, code) = {
  let c = tokens.color
  let src = if type(code) == content and code.func() == raw { code.text } else { str(code) }
  let lines = src.split("\n")

  block(
    width: 100%,
    fill: c.ink,
    {
      // Header bar
      block(
        width: 100%,
        above: 0pt,
        below: 0pt,
        stroke: (bottom: tokens.stroke.rule + c.code-rule),
        inset: (x: 13.5pt, y: 8.25pt),
        grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          text(
            font: tokens.font.mono,
            size: tokens.size.code-head,
            tracking: tokens.tracking.mono,
            fill: c.pale,
            meta,
          ),
          badge(verdict),
        ),
      )
      // Code lines
      block(
        width: 100%,
        above: 0pt,
        below: 0pt,
        inset: (x: 15pt, y: 13.5pt),
        {
          show raw: set text(font: tokens.font.mono, size: tokens.size.code-body)
          set text(
            font: tokens.font.mono,
            size: tokens.size.code-body,
            fill: c.white,
          )
          stack(
            spacing: 6.5pt,
            ..lines.enumerate().map(((idx, ln)) => {
              let line-no = idx + 1
              if highlight != none and line-no == highlight {
                box(
                  fill: c.blue,
                  inset: (x: 6pt, y: 2.5pt),
                  raw(ln),
                )
              } else {
                raw(ln)
              }
            }),
          )
        },
      )
    },
  )
}

// Verdict card + Demo 2-column layout
#let verdict-card(meta: [], verdict: "PASS", claim: [], ref: []) = {
  let c = tokens.color
  block(
    width: 100%,
    fill: c.surface,
    stroke: (left: tokens.stroke.accent-left + c.blue),
    inset: (x: 12pt, y: 9.75pt),
    stack(
      spacing: 4.5pt,
      grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(
          font: tokens.font.mono,
          size: tokens.size.verdict-meta,
          tracking: tokens.tracking.mono,
          fill: c.muted,
          upper(meta),
        ),
        badge(verdict),
      ),
      text(
        font: tokens.font.serif,
        style: "italic",
        size: tokens.size.verdict-quote,
        fill: c.ink,
        par(leading: 0.36em, claim),
      ),
      text(
        font: tokens.font.mono,
        size: tokens.size.verdict-code,
        fill: c.blue,
        ref,
      ),
    ),
  )
}

#let demo-layout(steps, url: [], verdicts) = {
  let c = tokens.color
  grid(
    columns: (1.05fr, 0.95fr),
    column-gutter: 21pt,
    align: (left + horizon, left + horizon),
    {
      // Compact term list override for demo steps
      show terms: it => {
        let items = it.children
        stack(
          spacing: 3pt,
          ..items.enumerate().map(((i, item)) => block(
            width: 100%,
            stroke: if i < items.len() - 1 { (bottom: tokens.stroke.rule + c.border) } else { none },
            inset: (x: 6pt, y: 9pt),
            grid(
              columns: (116pt, 1fr),
              column-gutter: 12pt,
              align: (left + top, left + top),
              text(size: tokens.size.demo-term, weight: 600, fill: c.blue, item.term),
              text(size: tokens.size.demo-body, fill: c.ink, item.description),
            ),
          )),
        )
      }
      steps
      v(12pt)
      block(
        width: 100%,
        fill: c.ink,
        inset: (x: 10.5pt, y: 9pt),
        text(
          font: tokens.font.mono,
          size: 9.75pt,
          tracking: tokens.tracking.mono,
          fill: c.white,
          url,
        ),
      )
    },
    stack(spacing: 8.25pt, ..verdicts),
  )
}

// Highlighted first row for native term lists (Backup 1: Buzzard stack)
#let highlight-first-term(body) = {
  let c = tokens.color
  show terms: it => {
    let items = it.children
    stack(
      spacing: 3pt,
      ..items.enumerate().map(((i, item)) => {
        let is-hl = i == 0
        block(
          width: 100%,
          fill: if is-hl { c.surface } else { none },
          stroke: (
            left: if is-hl { tokens.stroke.accent-left + c.blue } else { none },
            bottom: if i < items.len() - 1 { tokens.stroke.rule + c.border } else { none },
          ),
          inset: (x: 10.5pt, y: 11.25pt),
          grid(
            columns: (180pt, 1fr),
            column-gutter: 15pt,
            align: (left + top, left + top),
            text(size: tokens.size.stack-term, weight: 600, fill: c.blue, item.term),
            text(size: tokens.size.stack-body, fill: c.ink, item.description),
          ),
        )
      }),
    )
  }
  body
}

// Key lines list (Takeaways slide): styles native bullet list with blue accent bars
#let key-lines(body) = {
  let c = tokens.color
  show list: it => stack(
    spacing: 13.5pt,
    ..it.children.map(item => block(
      width: 100%,
      stroke: (left: tokens.stroke.accent-left + c.blue),
      inset: (left: 13.5pt, y: 1pt),
      text(size: tokens.size.key-line, fill: c.ink, item.body),
    )),
  )
  body
}

// Table helpers & role-scoped table wrappers
#let sub(body) = text(
  font: tokens.font.mono,
  size: tokens.size.table-sub,
  weight: 400,
  fill: tokens.color.muted,
  body,
)

#let num(body, bold: false) = align(right, text(
  font: tokens.font.mono,
  weight: 400,
  stroke: if bold { 0.35pt + tokens.color.ink } else { none },
  body,
))

// Scoped rule: highlight specific body rows (1-indexed body rows) in pale blue
#let highlight-rows(rows, body) = {
  let c = tokens.color
  set table(
    fill: (x, y) => {
      if y == 0 { c.blue }
      else if y in rows { c.pale }
      else if calc.even(y) { c.surface }
      else { none }
    },
  )
  body
}

// Scoped rule: compact ranking table (Slide 18)
#let ranking-table(highlight: (), body) = {
  let c = tokens.color
  set text(size: tokens.size.table-compact)
  set table(
    inset: (x: tokens.space.table-inset-x, y: tokens.space.table-compact-y),
    fill: (x, y) => {
      if y == 0 { c.blue }
      else if y in highlight { c.pale }
      else if calc.even(y) { c.surface }
      else { none }
    },
  )
  // Override global first-column weight since col 0 is numeric Rank
  show table.cell.where(x: 0): it => {
    if it.y > 0 { set text(weight: 400); it } else { it }
  }
  body
}

// APA reference list styling (hanging indent, compact leading, underlined links)
#let references-list(body) = {
  let c = tokens.color
  set text(size: tokens.size.ref, fill: c.ink)
  set par(leading: 0.35em, spacing: 9pt, hanging-indent: 18pt)
  show link: it => underline(offset: 1.5pt, stroke: 0.6pt + c.blue, text(fill: c.blue, it))
  body
}

// -----------------------------------------------------------------------------
// Top-level deck template (`#show: deck.with(...)`)
// -----------------------------------------------------------------------------
#let deck(
  title: "",
  author: "",
  brand: "",
  lang: "en",
  body,
) = {
  let c = tokens.color

  set document(title: title, author: author)

  set page(
    width: tokens.page.width,
    height: tokens.page.height,
    fill: c.white,
    margin: (
      top: tokens.page.content-top,
      bottom: tokens.page.content-bottom,
      x: tokens.page.pad-x,
    ),
    header-ascent: 10pt,
    footer-descent: 9pt,
    header: _render-header(),
    footer: _render-footer(dark: false),
  )

  set text(
    font: tokens.font.sans,
    size: tokens.size.body,
    weight: 400,
    fill: c.ink,
    lang: lang,
  )

  // Global H1 rule: starts a new slide, applies brand e/i glyph variations,
  // and inserts flexible space below so body centers vertically above takeaway.
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set text(
      font: tokens.font.sans,
      size: tokens.size.h1,
      weight: 500,
      tracking: tokens.tracking.display,
      fill: c.blue,
    )
    set par(leading: 0.25em)
    block(width: 100%, above: 0pt, below: 10.5pt, apply-brand-glyphs(it.body))
    v(1fr)
  }

  // Global H2 rule (card / section subheadings)
  show heading.where(level: 2): it => {
    set text(
      font: tokens.font.sans,
      size: tokens.size.h2,
      weight: 500,
      tracking: tokens.tracking.h2,
      fill: c.blue,
    )
    block(above: 0pt, below: 7.5pt, it.body)
  }

  // Global quote rule: pull quotes (with attribution) and case claims (without)
  show quote: it => {
    let has-cite = it.attribution != none
    let sz = if has-cite { tokens.size.quote } else { tokens.size.case-claim }
    block(
      width: 100%,
      stroke: (left: tokens.stroke.accent-left + c.blue),
      inset: if has-cite { (left: 19.5pt, y: 4.5pt) } else { (left: 15pt, y: 2pt) },
      above: 0pt,
      below: if has-cite { 10pt } else { 16.5pt },
      {
        show strong: s => text(stroke: 0.45pt + c.ink, s.body)
        text(
          font: tokens.font.serif,
          style: "italic",
          weight: 400,
          size: sz,
          fill: c.ink,
          par(leading: 0.38em, it.body),
        )
        if has-cite {
          v(10.5pt)
          text(
            font: tokens.font.mono,
            size: tokens.size.quote-cite,
            fill: c.blue,
            it.attribution,
          )
        }
      },
    )
  }

  // Global term list rule (`/ Term: Description` → two-column blue/ink stack)
  show terms: it => {
    let items = it.children
    stack(
      spacing: 3pt,
      ..items.enumerate().map(((i, item)) => block(
        width: 100%,
        stroke: if i < items.len() - 1 { (bottom: tokens.stroke.rule + c.border) } else { none },
        inset: (x: 10.5pt, y: 11.25pt),
        grid(
          columns: (180pt, 1fr),
          column-gutter: 15pt,
          align: (left + top, left + top),
          text(size: tokens.size.stack-term, weight: 600, fill: c.blue, item.term),
          text(size: tokens.size.stack-body, fill: c.ink, item.description),
        ),
      )),
    )
  }

  // Global table defaults (scoped wrappers can override per role)
  set table(
    inset: (x: tokens.space.table-inset-x, y: tokens.space.table-inset-y),
    align: left + top,
    fill: (x, y) => {
      if y == 0 { c.blue }
      else if calc.even(y) { c.surface }
      else { none }
    },
    stroke: (x, y) => (
      top: if y == 0 { tokens.stroke.card-top + c.blue } else { none },
      bottom: if y > 0 { tokens.stroke.rule + c.border } else { none },
      left: none,
      right: none,
    ),
  )

  show table: it => {
    set text(size: tokens.size.table-body, fill: c.ink)
    set par(leading: 0.34em)
    it
  }

  show table.cell.where(y: 0): it => {
    set text(
      font: tokens.font.mono,
      size: tokens.size.table-head,
      weight: 400,
      tracking: tokens.tracking.table-head,
      fill: c.white,
    )
    upper(it)
  }

  show table.cell.where(x: 0): it => {
    if it.y > 0 {
      set text(weight: 500)
      it
    } else {
      it
    }
  }

  // Inline raw code
  show raw.where(block: false): it => text(font: tokens.font.mono, it)

  // Initialize brand state before rendering document body
  _brand-state.update(brand)
  body
}
