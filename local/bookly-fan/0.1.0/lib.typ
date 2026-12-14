#import "@local/numberingx:0.0.1": formatter
#import "@preview/subpar:0.2.2"
#import "themes/fancy-x.typ": fancy-x

#let fig-supplement = [Рис.]

// Appendix
#let appendix(body) = context {
  set heading(numbering: formatter("{upper-russian}.{1}."))

  // Reset heading counter
  counter(heading.where(level: 1)).update(0)

  // Reset heading counter for the table of contents
  counter(heading).update(0)

  body
}

// Subfigure
#let subfigure = subpar.grid.with(
  gap: 1em,
  numbering: n => {numbering(formatter("{upper-russian}.{1}."), counter(heading).get().first() , n)},
  numbering-sub-ref: (m, n) => {numbering(formatter("{upper-russian}.{1}{lower-russian}"), counter(heading).get().first(), m, n)},
  supplement: fig-supplement,
  show-sub: it => {set figure.caption(position: bottom); it}
)

#let bookly-fan(body) = context {
  // Figures
  let numbering-fig = n => {
      let h1 = counter(heading).get().first()
      numbering(formatter("{upper-russian}.{1}"), h1, n)
  }

  show figure.where(kind: image): set figure(
    supplement: fig-supplement,
    numbering: numbering-fig,
    gap: 1.5em
  )

  // Tables
  show figure.where(kind: table): set figure(
    numbering: numbering-fig,
  )

  // Equations
  let numbering-eq = (..n) => {
    let h1 = counter(heading).get().first()
    numbering(formatter("({upper-russian}.{1})"), h1, ..n)
  }

  set math.equation(numbering: numbering-eq)

  body
}
