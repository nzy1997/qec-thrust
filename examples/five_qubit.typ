#import "@preview/cetz:0.4.0": canvas
#import "../lib.typ": *

#set page(width: auto, height: auto, margin: 5pt)

#canvas({
  import draw: content
  let code = five-qubit-code((0, 0), size: 3, name: "perfect-five")
  (code.draw-background)()
  (code.highlight-stabilizer)(1)
  content((0, 0), [$g_1 = X Z Z X I$])
})
