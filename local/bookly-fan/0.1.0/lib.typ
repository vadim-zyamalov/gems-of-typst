#import "@local/bookly:5.3.2": *
#import "@local/numberingx:0.0.2": formatter
#import "@preview/subpar:0.2.2"

#import "themes/classic-x.typ": classic-x
#import "themes/fancy-x.typ": fancy-x
#import "themes/modern-x.typ": modern-x
#import "themes/obook-x.typ": obook-x
#import "themes/orly-x.typ": orly-x
#import "themes/pretty-x.typ": pretty-x

#let fig-supplement = [Рис.]

// Appendix
#let appendix(body) = context {
  states.isappendix.update(true)

  set heading(numbering: formatter("{upper-russian}.{1}."))

  // Reset heading counter
  counter(heading.where(level: 1)).update(0)

  // Reset heading counter for the table of contents
  counter(heading).update(0)

  body
}

// Subfigure
#let subfigure = context {
  let numbering-fig = if not states.isappendix.get() {
    "1.1."
  } else {
    formatter("{upper-russian}.{1}.")
  }
  let numbering-sub-ref = if not states.isappendix.get() {
    formatter("{1}.{1}{lower-russian}")
  } else {
    formatter("{upper-russian}.{1}{lower-russian}")
  }
  subpar.grid.with(
    gap: 1em,
    numbering: n => { numbering(numbering-fig, counter(heading).get().first(), n) },
    numbering-sub-ref: (m, n) => {
      numbering(numbering-sub-ref, counter(heading).get().first(), m, n)
    },
    supplement: fig-supplement,
    show-sub: it => {
      set figure.caption(position: bottom)
      it
    },
  )
}

#let bookly-fan(body) = context {
  // Figures
  let numbering-fig = n => {
    let h1 = counter(heading).get().first()
    let num = if not states.isappendix.get() { "1.1" } else { formatter("{upper-russian}.{1}") }
    numbering(num, h1, n)
  }

  show figure.where(kind: image): set figure(
    supplement: fig-supplement,
    numbering: numbering-fig,
    gap: 1.5em,
  )

  // Tables
  show figure.where(kind: table): set figure(
    numbering: numbering-fig,
  )

  // Equations
  let numbering-eq = (..n) => {
    let h1 = counter(heading).get().first()
    let num = if not states.isappendix.get() { "(1.1)" } else { formatter("({upper-russian}.{1})") }
    numbering(num, h1, ..n)
  }

  set math.equation(numbering: numbering-eq)

  body
}
