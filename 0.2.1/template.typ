#import "@preview/ctheorems:1.1.3": thmenv, thmrules
#import "@preview/showybox:2.0.3": showybox

#let boxcounting = "heading"
#let boxnumbering = "1.1.1.1.1.1"

#let definition = thmenv(
  "Definicja",
  boxcounting,
  none,
  (name, number, body, ..args) => {
    showybox(
      title: [*#name* #h(1fr) Definicja #number],
      frame: (
        border-color: black,
        title-color: olive.lighten(30%),
        body-color: olive.lighten(95%),
        footer-color: olive.lighten(80%),
      ),
      ..args.named(),
      body,
    )
  },
).with(numbering: boxnumbering)

#let example = thmenv(
  "Przykład",
  boxcounting,
  none,
  (name, number, body, ..args) => {
    showybox(
      title: [*#name* #h(1fr) Przykład #number],
      frame: (
        border-color: black,
        title-color: purple.lighten(30%),
        body-color: purple.lighten(95%),
        footer-color: purple.lighten(80%),
      ),
      ..args.named(),
      body,
    )
  },
).with(numbering: boxnumbering)

#let note = thmenv(
  "Notatka",
  boxcounting,
  none,
  (name, number, body, ..args) => {
    showybox(
      title: [*#name* #h(1fr) Notatka #number],
      frame: (
        border-color: black,
        title-color: blue.lighten(30%),
        body-color: blue.lighten(95%),
        footer-color: blue.lighten(80%),
      ),
      ..args.named(),
      body,
    )
  },
).with(numbering: boxnumbering)

#let attention = thmenv(
  "Uwaga",
  boxcounting,
  none,
  (name, number, body, ..args) => {
    showybox(
      title: [*#name* #h(1fr) Uwaga #number],
      frame: (
        border-color: black,
        title-color: rgb("#DC143C").lighten(30%),
        body-color: rgb("#DC143C").lighten(95%),
        footer-color: rgb("#DC143C").lighten(80%),
      ),
      ..args.named(),
      body,
    )
  },
).with(numbering: boxnumbering)

#let quote = thmenv(
  "Cytat",
  boxcounting,
  none,
  (name, number, body, ..args) => {
    showybox(
      title: [*#name* #h(1fr) Cytat #number],
      frame: (
        border-color: black,
        title-color: black.lighten(30%),
        body-color: black.lighten(95%),
        footer-color: black.lighten(80%),
      ),
      ..args.named(),
      body,
    )
  },
).with(numbering: boxnumbering)

#let arkona(
  title: "",
  abstract: none,
  authors: (),
  date: none,
  body,
) = {
  set document(author: authors.map(a => a.name), title: title)
  set page(
    margin: (left: 20mm, right: 20mm, top: 25mm, bottom: 30mm),
    numbering: "1.",
    number-align: center,
  )
  set text(font: "New Computer Modern", lang: "pl", size: 13pt)
  show math.equation: set text(weight: 400)
  show math.equation: set block(spacing: 0.65em)
  set math.equation(numbering: "(1)")
  set heading(numbering: "1.1.")

  show raw.where(block: true): it => {
    let i = 0
    set par(justify: false)
    grid(
      columns: (100%, 100%),
      column-gutter: -100%,
      block(width: 100%, inset: 1em, for line in it.text.split("\n") {
        i += 1
        box(width: 0pt, align(right, str(i) + h(2em)))
        linebreak()
      }),
      block(fill: luma(248), stroke: 1pt + black, width: 100%, inset: 1em, it),
    )
  }

  // Set run-in subheadings, starting at level 4.
  show heading: it => {
    // H1 and H2
    if it.level == 1 {
      pad(
        bottom: 10pt,
        it,
      )
    } else if it.level == 2 {
      pad(
        bottom: 8pt,
        it,
      )
    } else if it.level == 3 {
      pad(
        bottom: 6pt,
        it,
      )
    } else if it.level > 3 {
      text(11pt, weight: "bold", it.body + " ")
    } else {
      it
    }
  }

  line(length: 100%, stroke: 2pt)
  // Title row.
  pad(
    bottom: 4pt,
    top: 4pt,
    align(center)[
      #block(text(weight: 500, 1.75em, title))
      #v(1em, weak: true)
    ],
  )
  line(length: 100%, stroke: 2pt)

  // Author information.
  pad(
    top: 0.5em,
    x: 2em,
    grid(
      columns: (1fr,) * calc.min(3, authors.len()),
      gutter: 1em,
      ..authors.map(author => align(center)[
        #grid(
          columns: auto,
          rows: 2pt,
          [*#author.name*],
        )
        #if "email" in author and author.email != none [
          \ #author.email
        ]

        #if "affiliation" in author and author.affiliation != none [
          \ #author.affiliation
        ]
      ]),
    ),
  )

  align(center)[#date]

  // Abstract.
  if abstract != none {
    pad(
      x: 3em,
      top: 1em,
      bottom: 0.4em,
      align(center)[
        #heading(
          outlined: false,
          numbering: none,
          text(0.85em, smallcaps[Abstrakt]),
        )
        #set par(justify: true)
        #set text(hyphenate: false)

        #abstract
      ],
    )
  }
  pagebreak()

  outline(indent: 1.5em)
  pagebreak()

  // Main body.
  set par(justify: true)
  set text(hyphenate: false)
  body
}
