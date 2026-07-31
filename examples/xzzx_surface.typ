#import "@preview/cetz:0.4.0": canvas
#import "../lib.typ": *

#set page(width: auto, height: auto, margin: 5pt)

#canvas({
  let code = xzzx-surface-code((0, 0), 5, 5, size: 1.1, name: "xzzx-example")
  (code.draw-background)()
  (code.highlight-stabilizer)(("face", 1, 1))
  (code.highlight-logical)("z", edge-stroke: (paint: blue, thickness: 1.2pt))
  (code.highlight-error-chain)(((0, 4), (1, 3), (2, 2), (3, 1), (4, 0)), pauli: "Z")
})
