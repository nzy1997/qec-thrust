#import "@preview/cetz:0.4.0": canvas
#import "../lib.typ": *

#set page(width: auto, height: auto, margin: 12pt)

#canvas({
  let code = bivariate-bicycle-code((0, 0), size: 0.9, name: "bb-72")
  (code.draw-background)(show-labels: true)
  (code.highlight-check)(("X", 0, 0))
  (code.highlight-check)(
    ("Z", 3, 3),
    a-stroke: (paint: purple, thickness: 1.1pt),
    b-stroke: (paint: green, thickness: 1.1pt),
  )
})
