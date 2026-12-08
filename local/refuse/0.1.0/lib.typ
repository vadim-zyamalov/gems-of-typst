#let fallback = it => text(fill: red, weight: "bold")[@#str(it.target)]

#let refuse(fb: fallback, body) = {
  show ref: it => {
    if query(it.target) == () { if type(fb) == str { fb } else { fb(it) } } else { it }
  }

  body
}
