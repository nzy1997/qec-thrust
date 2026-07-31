#import "@preview/cetz:0.4.0": canvas
#import "../lib.typ": *

#let code = xzzx-surface-code((0, 0), 3, 3, name: "xzzx-test")
#assert(code.qubits.len() == 9)
#assert(code.stabilizers.len() == 8)
#assert(code.boundaries.len() == 4)
#assert(code.stabilizers.filter(stabilizer => stabilizer.kind == "face").all(
  stabilizer => stabilizer.paulis == ("X", "Z", "Z", "X")
))
#assert(code.boundaries.all(stabilizer => stabilizer.support.len() == 2))

#let pauli-at(operator, qubit-id) = {
  let found = "I"
  for term in operator.terms {
    if term.qubit == qubit-id {
      found = term.pauli
    }
  }
  found
}

#let symplectic-parity(target-code, left, right) = {
  let count = 0
  for qubit in target-code.qubits {
    let a = pauli-at(left, qubit.id)
    let b = pauli-at(right, qubit.id)
    if a != "I" and b != "I" and a != b {
      count += 1
    }
  }
  calc.rem(count, 2)
}

#let assert-valid-code(target-code) = {
  for i in range(target-code.stabilizers.len()) {
    for j in range(i + 1, target-code.stabilizers.len()) {
      assert(symplectic-parity(target-code, target-code.stabilizers.at(i), target-code.stabilizers.at(j)) == 0)
    }
    assert(symplectic-parity(target-code, target-code.stabilizers.at(i), target-code.logical-operators.x) == 0)
    assert(symplectic-parity(target-code, target-code.stabilizers.at(i), target-code.logical-operators.z) == 0)
  }
  assert(symplectic-parity(target-code, target-code.logical-operators.x, target-code.logical-operators.z) == 1)
}
#assert-valid-code(code)

#let rectangular = xzzx-surface-code((0, 0), 4, 3, type-tag: false, name: "xzzx-rect-test")
#assert(rectangular.qubits.len() == 12)
#assert(rectangular.stabilizers.len() == 11)
#assert(rectangular.boundaries.len() == 5)
#assert(rectangular.stabilizers.filter(stabilizer => stabilizer.kind == "face").all(
  stabilizer => stabilizer.paulis == ("Z", "X", "X", "Z")
))
#assert-valid-code(rectangular)

#canvas({
  (code.draw-background)(show-stabilizer-labels: true)
  (code.highlight-stabilizer)(("face", 0, 0))
  (code.highlight-stabilizer)(("left", 0))
  (code.highlight-logical)("x")
  (code.highlight-error-chain)(((0, 2), (1, 1), (2, 0)), pauli: "z")
})
