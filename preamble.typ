#import "prehamble/macros.typ": *
#import "prehamble/scripts.typ": *
#import "prehamble/boxes.typ": *
#import "prehamble/boxes-plus.typ": *

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#let code(s, lang: "haskell") = shaded(raw(s, lang: lang), color: gray.lighten(50%))
#let code-path = "code/"
#let code-box(source, lang: "haskell") = {
  let text = read(code-path + source)
  round-box(
    head-bar: false,
    box-color: gray.lighten(50%),
    [],
    raw(text, lang: lang)
  )
}

#let catedge(dir, shape, label, bend: 0deg) = edge(dir, shape, label, bend: bend)
#let catsedge(shape, label) = edge("ud", shape, label, bend: 120deg)
#let cat-diagram(body) = align(center, diagram(
  label-size: 0.8em,
  label-sep: 0.2em,
  spacing: (3em, 1.8em),
  body
))

#let Ob = math.op([Ob])
#let Set = math.bold("Set")
#let Hask = math.bold("Hask")
#let One = math.bold("1")
#let Zero = math.bold("0")
#let Free = $op(bold("Free"))$

#let preamble(doc) = {
  import "prehamble/layout.typ": *
  import "prehamble/fix-lists.typ": *
  set text(font: ("STIX Two Text", "Noto Serif Thai"), stretch: 90%)
  set par(justify: true)
  show heading: set par(justify: false)
  show math.equation: set text(font: "STIX Two Math")
  show raw: set text(font: "Maple Monomon NF")
  show: headings
  show: head-foot
  show: fix-lists
  doc
}
