#let ink = rgb("#111318")
#let blue = rgb("#0B4DBB")
#let gray = luma(95%)
#let refs = json("references.json")

#let cit(key, loc: none) = {
  let r = refs.at(key)
  link(label("ref-" + key), text(
    fill: blue,
  )[(#r.short, #r.year#if loc != none [, #loc])])
}

#let source(body) = block(above: 3pt, below: 7pt)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.35em)
  #text(10.5pt)[_Nguồn:_ #body]
]

#let unnum(title, outlined: true) = [
  #pagebreak(weak: true)
  #heading(level: 1, numbering: none, outlined: outlined)[#title]
]

#let panel(body) = block(
  width: 100%,
  inset: 9pt,
  stroke: 0.55pt + ink,
  fill: white,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.35em)
  #set text(size: 11pt)
  #set align(left)
  #body
]

#let stage(title, subtitle) = block(
  width: 100%,
  inset: (x: 6pt, y: 9pt),
  fill: gray,
  stroke: 0.5pt + ink,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.35em)
  #align(center)[*#title* #linebreak() #text(10.5pt)[#subtitle]]
]

#let flow(items, caption) = figure(
  panel(grid(
    columns: (1fr, auto, 1fr, auto, 1fr),
    column-gutter: 5pt,
    align: horizon,
    stage(items.at(0).at(0), items.at(0).at(1)),
    [→],
    stage(items.at(1).at(0), items.at(1).at(1)),
    [→],
    stage(items.at(2).at(0), items.at(2).at(1)),
  )),
  kind: image,
  supplement: [Hình],
  caption: caption,
)

#let report-table(columns, ..cells) = {
  set align(left)
  set text(size: 11.5pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.35em, spacing: 4pt)
  table(columns: columns, inset: (x: 6pt, y: 6pt), stroke: 0.45pt + ink, fill: (
      _,
      y,
    ) => if y == 0 { gray }, ..cells)
}

#let reference-list() = {
  set text(size: 12pt)
  set par(
    first-line-indent: 0pt,
    hanging-indent: 1.25cm,
    leading: 0.45em,
    spacing: 8pt,
    justify: false,
  )
  for (key, r) in refs.pairs().sorted(key: pair => pair.at(1).sort) {
    [
      #block(breakable: false)[
        #par[
          #r.author (#r.year).
          #if key == "caron" {
            link(r.url, r.title)
            [. #emph[Annales. Histoire, Sciences Sociales, 53]#text[(4–5), 859–885.] #link(r.url)[DOI]]
          } else {
            if r.url != "" { link(r.url, emph(r.title)) } else { emph(r.title) }
            [. #r.details]
          }
        ]
      ]#label("ref-" + key)
    ]
  }
}
