#import "config.typ": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *

#set document(
  title: "Một số mô hình công nghiệp hóa, hiện đại hóa trên thế giới và bài học cho Việt Nam",
  author: ("Lý Huy Hoàng", "Lương Hải Long", "Đỗ Hải Đăng", "Phùng Trúc Quỳnh"),
  keywords: (
    "Kinh tế chính trị Mác – Lênin",
    "Công nghiệp hóa",
    "Hiện đại hóa",
    "Nhóm 4",
    "Đảng Ta",
  ),
)
#set page(paper: "a4", margin: (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm))
#set text(
  font: "Times New Roman",
  size: 13pt,
  lang: "vi",
  fill: ink,
  top-edge: 0.8em,
  bottom-edge: -0.2em,
)
#set par(justify: true, leading: 0.5em, spacing: 6pt, first-line-indent: (
  amount: 1.25cm,
  all: true,
))
#set heading(numbering: "1.1.1")
#show: codly-init.with()
#codly(
  languages: codly-languages,
  stroke: 0.55pt + luma(50%),
  radius: 2pt,
  fill: luma(98%),
)
#show raw: set text(font: "Times New Roman")
#show raw.where(block: false): it => box(
  fill: gray,
  inset: (x: 3pt, y: 1pt),
  stroke: 0.4pt + luma(85%),
  radius: 1.5pt,
)[#it]
#show link: set text(fill: blue)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(width: 100%, above: 3pt, below: 14pt)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    #align(center)[
      #if it.numbering != none and counter(heading).get().first() == 1 [
        #text(13pt, weight: "bold")[II. NỘI DUNG CHÍNH]
        #v(9pt)
      ]
      #if it.numbering != none [#text(
          16pt,
          weight: "bold",
        )[CHƯƠNG #counter(heading).display()]#v(5pt)]
      #text(15pt, weight: "bold")[#it.body]
      #v(7pt)
      #line(length: 6cm, stroke: 0.7pt + ink)
    ]
  ]
}
#show heading.where(level: 2): set text(size: 13.5pt, weight: "bold")
#show heading.where(level: 3): set text(
  size: 13pt,
  weight: "bold",
  style: "italic",
)
#show heading: set block(above: 10pt, below: 6pt)
#set figure(gap: 0.32em)
#set figure.caption(separator: [: ])
#show figure.caption: cap => [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.35em)
  #text(11pt, weight: "bold")[#cap.supplement #context cap.counter.display(
      cap.numbering,
    )#cap.separator#cap.body]
  #v(3pt)
]

#include "cover.typ"

#set page(numbering: "i", number-align: right + bottom)
#counter(page).update(1)
#unnum([MỤC LỤC], outlined: false)
#{
  set text(size: 12pt)
  set par(first-line-indent: 0pt, leading: 0.35em, spacing: 3pt)
  outline(title: none, depth: 2, indent: auto)
}
#include "front.typ"

#pagebreak()
#set page(numbering: "1", number-align: right + bottom)
#counter(page).update(1)
#include "introduction.typ"
#counter(heading).update(0)
#include "chapter1.typ"
#include "chapter2.typ"
#include "chapter3.typ"
#include "conclusion.typ"
#unnum([IV. TÀI LIỆU THAM KHẢO])
#reference-list()
