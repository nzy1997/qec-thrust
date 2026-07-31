#import "@preview/cetz:0.4.0": canvas
#import "../lib.typ": *

#let code = five-qubit-code((0, 0), size: 2, name: "five-test")
#assert(code.qubits.len() == 5)
#assert(code.stabilizers.len() == 4)
#assert(code.stabilizers.at(0).paulis == ("X", "Z", "Z", "X", "I"))
#assert(code.stabilizers.all(stabilizer => stabilizer.support.len() == 4))
#assert(code.logical-operators.x.support.len() == 5)
#assert(code.logical-operators.z.support.len() == 5)

#let symplectic-parity(left, right) = {
  let count = 0
  for (a, b) in left.zip(right) {
    if a != "I" and b != "I" and a != b {
      count += 1
    }
  }
  calc.rem(count, 2)
}

#for i in range(code.stabilizers.len()) {
  for j in range(i + 1, code.stabilizers.len()) {
    assert(symplectic-parity(code.stabilizers.at(i).paulis, code.stabilizers.at(j).paulis) == 0)
  }
  assert(symplectic-parity(code.stabilizers.at(i).paulis, code.logical-operators.x.paulis) == 0)
  assert(symplectic-parity(code.stabilizers.at(i).paulis, code.logical-operators.z.paulis) == 0)
}
#assert(symplectic-parity(code.logical-operators.x.paulis, code.logical-operators.z.paulis) == 1)

#canvas({
  (code.draw-background)(show-qubit-labels: false)
  (code.highlight-qubit)(1)
  (code.highlight-stabilizer)(2)
  (code.highlight-logical)("Z")
})
