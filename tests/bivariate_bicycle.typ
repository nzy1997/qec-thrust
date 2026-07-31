#import "@preview/cetz:0.4.0": canvas
#import "../lib.typ": *

#let code = bivariate-bicycle-code((0, 0), name: "bb-test")
#assert(code.code-parameters == (n: 72, k: 12, d: 6, label: "[[72,12,6]]"))
#assert(code.qubits.len() == 72)
#assert(code.x-checks.len() == 36)
#assert(code.z-checks.len() == 36)
#assert(code.checks.len() == 72)
#assert(code.tanner-edges.len() == 432)
#assert(code.checks.all(check => check.support.len() == 6))

#let first-x = code.x-checks.at(0)
#assert(first-x.support == (
  ("L", 3, 0), ("L", 0, 1), ("L", 0, 2),
  ("R", 0, 3), ("R", 1, 0), ("R", 2, 0),
))
#let first-z = code.z-checks.at(0)
#assert(first-z.support == (
  ("L", 0, 3), ("L", 5, 0), ("L", 4, 0),
  ("R", 3, 0), ("R", 0, 5), ("R", 0, 4),
))

#let contains-id(ids, target) = ids.any(id => id == target)
#let overlap-parity(left, right) = {
  let count = 0
  for id in left.support {
    if contains-id(right.support, id) {
      count += 1
    }
  }
  calc.rem(count, 2)
}

#for x-check in code.x-checks {
  for z-check in code.z-checks {
    assert(overlap-parity(x-check, z-check) == 0)
  }
}

#for qubit in code.qubits {
  let x-degree = code.x-checks.filter(check => contains-id(check.support, qubit.id)).len()
  let z-degree = code.z-checks.filter(check => contains-id(check.support, qubit.id)).len()
  assert(x-degree == 3)
  assert(z-degree == 3)
}

#let custom = bivariate-bicycle-code(
  (0, 0),
  l: 5,
  m: 4,
  a-shifts: ((1, 0), (0, 1), (2, 0)),
  b-shifts: ((0, 2), (1, 1), (3, 0)),
  name: "bb-custom-test",
)
#assert(custom.code-parameters.n == 40)
#assert(custom.code-parameters.k == none)
#assert(custom.checks.len() == 40)
#for x-check in custom.x-checks {
  for z-check in custom.z-checks {
    assert(overlap-parity(x-check, z-check) == 0)
  }
}

#canvas({
  (code.draw-background)(show-labels: true)
  (code.highlight-qubit)(("L", 0, 0))
  (code.highlight-check)(("X", 0, 0))
  (code.draw-connectivity)(kind: "Z", polynomial: "B")
})
