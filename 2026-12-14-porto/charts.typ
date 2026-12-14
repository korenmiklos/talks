// Data-driven vector charts rendered natively in Typst.
// Keeps chart presentation separate from slide data.

#import "design-tokens.typ": tokens

// Horizontal bar chart (e.g. package language shares)
#let bar-chart(
  items,
  max-val: 45,
  label-width: 72pt,
  bar-height: 16.5pt,
  row-gap: 12pt,
  accent-top: 1,
  mid-top: 3,
) = {
  let c = tokens.color
  let bar-color(idx) = {
    if idx < accent-top { c.blue }
    else if idx < mid-top { c.bar-mid }
    else { c.bar-light }
  }

  layout(avail => {
    let plot-w = avail.width - label-width - 42pt
    let total-h = items.len() * bar-height + (items.len() - 1) * row-gap + 8pt

    block(width: avail.width, height: total-h, {
      // Vertical baseline axis
      place(
        top + left,
        dx: label-width + 8pt,
        dy: 0pt,
        line(start: (0pt, 0pt), end: (0pt, total-h), stroke: tokens.stroke.axis + c.ink),
      )

      for (idx, item) in items.enumerate() {
        let y = 4pt + idx * (bar-height + row-gap)
        let frac = item.value / max-val
        let bw = plot-w * frac

        // Category label (right-aligned)
        place(
          top + left,
          dx: 0pt,
          dy: y + 2pt,
          box(width: label-width, align(right, text(
            font: tokens.font.sans,
            size: 11.25pt,
            weight: 500,
            fill: c.ink,
            item.label,
          ))),
        )

        // Bar rectangle
        place(
          top + left,
          dx: label-width + 8pt,
          dy: y,
          rect(width: bw, height: bar-height, fill: bar-color(idx), stroke: none),
        )

        // Numeric label
        place(
          top + left,
          dx: label-width + 8pt + bw + 7.5pt,
          dy: y + 2.5pt,
          text(
            font: tokens.font.mono,
            size: 10.5pt,
            weight: 400,
            fill: c.blue,
            item.display,
          ),
        )
      }
    })
  })
}

// Scatter + Pareto frontier chart with iso-accuracy diagonals
#let pareto-chart(
  frontier: (),
  dominated: (),
  iso-lines: (70, 75, 80),
  x-range: (5, 19),
  y-range: (0, 28),
  x-ticks: (6, 8, 10, 12, 14, 16, 18),
  y-ticks: (0, 5, 10, 15, 20, 25),
  x-label: "",
  y-label: "",
  legend-frontier: "Pareto frontier",
  legend-dominated: "Dominated",
  width: 810pt,
  height: 311.25pt,
) = {
  let c = tokens.color

  // Coordinate mapping matching the 1080x415 reference viewBox scaled by 0.75pt/px
  let ml = 63pt
  let mr = 39pt
  let mt = 18pt
  let mb = 42pt
  let pw = width - ml - mr
  let ph = height - mt - mb

  let xmin = x-range.at(0)
  let xmax = x-range.at(1)
  let ymin = y-range.at(0)
  let ymax = y-range.at(1)

  let sx(v) = ml + ((v - xmin) / (xmax - xmin)) * pw
  let sy(v) = mt + ph - ((v - ymin) / (ymax - ymin)) * ph

  align(center, block(width: width, height: height, {
    // Horizontal gridlines & Y ticks
    for yt in y-ticks {
      let y = sy(yt)
      place(
        top + left,
        line(start: (ml, y), end: (ml + pw, y), stroke: tokens.stroke.rule + c.border),
      )
      place(
        top + left,
        dx: 0pt,
        dy: y - 4.5pt,
        box(width: ml - 9pt, align(right, text(
          font: tokens.font.mono,
          size: 9.75pt,
          fill: c.muted,
          str(yt) + "%",
        ))),
      )
    }

    // Vertical gridlines & X ticks
    for xt in x-ticks {
      let x = sx(xt)
      place(
        top + left,
        line(start: (x, mt), end: (x, mt + ph), stroke: tokens.stroke.rule + c.border),
      )
      place(
        top + left,
        dx: x - 20pt,
        dy: mt + ph + 9pt,
        box(width: 40pt, align(center, text(
          font: tokens.font.mono,
          size: 9.75pt,
          fill: c.muted,
          str(xt) + "%",
        ))),
      )
    }

    // Iso-accuracy dashed diagonals (x + y = 100 - acc)
    for acc in iso-lines {
      let s = 100 - acc
      let x0 = xmin
      let y0 = s - x0
      let x1 = xmax
      let y1 = s - x1
      // Clip to plot box [xmin, xmax] x [ymin, ymax]
      if y0 > ymax {
        y0 = ymax
        x0 = s - y0
      }
      if y1 < ymin {
        y1 = ymin
        x1 = s - y1
      }
      place(
        top + left,
        line(
          start: (sx(x0), sy(y0)),
          end: (sx(x1), sy(y1)),
          stroke: (paint: c.bar-mid, thickness: 0.825pt, dash: (3.75pt, 3.75pt)),
        ),
      )
      // Label near right edge of line
      let lx = xmax - 0.6
      let ly = s - lx
      place(
        top + left,
        dx: sx(lx) - 62pt,
        dy: sy(ly) - 11pt,
        box(width: 60pt, align(right, text(
          font: tokens.font.mono,
          size: 8.25pt,
          fill: c.muted,
          str(acc) + "% acc",
        ))),
      )
    }

    // Main axes
    place(top + left, line(start: (ml, mt + ph), end: (ml + pw, mt + ph), stroke: tokens.stroke.axis + c.ink))
    place(top + left, line(start: (ml, mt), end: (ml, mt + ph), stroke: tokens.stroke.axis + c.ink))

    // Axis titles
    place(
      top + left,
      dx: ml,
      dy: height - 13pt,
      box(width: pw, align(center, text(
        font: tokens.font.mono,
        size: 9pt,
        tracking: 0.06em,
        fill: c.muted,
        upper(x-label),
      ))),
    )
    place(
      top + left,
      dx: 6pt,
      dy: mt + ph / 2,
      move(dx: -115pt, dy: -5pt, rotate(-90deg, origin: center, box(width: 240pt, align(center, text(
        font: tokens.font.mono,
        size: 9pt,
        tracking: 0.06em,
        fill: c.muted,
        upper(y-label),
      ))))),
    )

    // Pareto frontier polyline
    let fpts = frontier.map(p => (sx(p.x), sy(p.y)))
    for i in range(fpts.len() - 1) {
      place(
        top + left,
        line(start: fpts.at(i), end: fpts.at(i + 1), stroke: tokens.stroke.frontier + c.blue),
      )
    }

    // Dominated points & labels
    let r-dom = 3.9pt
    for p in dominated {
      let cx = sx(p.x)
      let cy = sy(p.y)
      place(
        top + left,
        dx: cx - r-dom,
        dy: cy - r-dom,
        circle(radius: r-dom, fill: c.surface, stroke: tokens.stroke.axis + c.muted),
      )
      if p.at("label", default: none) != none {
        let side = p.at("align", default: "right")
        let dx-off = p.at("dx", default: 0pt)
        let dy-off = p.at("dy", default: 0pt)
        if side == "left" {
          place(
            top + left,
            dx: cx - 128pt + dx-off,
            dy: cy - 4.5pt + dy-off,
            box(width: 120pt, align(right, text(
              font: tokens.font.sans,
              size: 9pt,
              fill: c.muted,
              p.label,
            ))),
          )
        } else {
          place(
            top + left,
            dx: cx + 8pt + dx-off,
            dy: cy - 4.5pt + dy-off,
            text(
              font: tokens.font.sans,
              size: 9pt,
              fill: c.muted,
              p.label,
            ),
          )
        }
      }
    }

    // Frontier points & labels
    let r-fr = 5.6pt
    for p in frontier {
      let cx = sx(p.x)
      let cy = sy(p.y)
      place(
        top + left,
        dx: cx - r-fr,
        dy: cy - r-fr,
        circle(radius: r-fr, fill: c.blue, stroke: 1.5pt + c.white),
      )
      if p.at("label", default: none) != none {
        let side = p.at("align", default: "right")
        let dx-off = p.at("dx", default: 0pt)
        let dy-off = p.at("dy", default: 0pt)
        let lbl-content = stack(
          spacing: 2.5pt,
          text(font: tokens.font.sans, size: 10.1pt, weight: 600, fill: c.ink, p.label),
          text(font: tokens.font.mono, size: 8.6pt, fill: c.blue, p.sub),
        )
        if side == "left" {
          place(
            top + left,
            dx: cx - 130pt + dx-off,
            dy: cy - 4pt + dy-off,
            box(width: 120pt, align(right, lbl-content)),
          )
        } else {
          place(
            top + left,
            dx: cx + 10pt + dx-off,
            dy: cy - 12pt + dy-off,
            lbl-content,
          )
        }
      }
    }

    // Legend box (top-right inside plot)
    place(
      top + left,
      dx: ml + pw - 193pt,
      dy: mt,
      rect(
        width: 184pt,
        height: 39pt,
        fill: c.white,
        stroke: tokens.stroke.rule + c.border,
        inset: (x: 8pt, y: 6pt),
        stack(
          spacing: 7pt,
          grid(
            columns: (14pt, 1fr),
            align: horizon,
            circle(radius: 4.5pt, fill: c.blue),
            text(font: tokens.font.mono, size: 9.75pt, weight: 400, fill: c.ink, legend-frontier),
          ),
          grid(
            columns: (14pt, 1fr),
            align: horizon,
            circle(radius: 3.75pt, fill: c.surface, stroke: tokens.stroke.axis + c.muted),
            text(font: tokens.font.mono, size: 9.75pt, fill: c.muted, legend-dominated),
          ),
        ),
      ),
    )
  }))
}
