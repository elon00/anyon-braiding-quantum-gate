import LeanVerify.Correctness
namespace LeanVerify
def anyon_braiding_quantum_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anyon_braiding_quantum_gateMint anyon_braiding_quantum_gateInit 2 (2 * anyon_braiding_quantum_gateUnitCostWei)).isSome = true := by decide
example : anyon_braiding_quantum_gateMint { anyon_braiding_quantum_gateInit with locked := 2 } 1 anyon_braiding_quantum_gateUnitCostWei = none := by decide
example : anyon_braiding_quantum_gateAcceptOwner anyon_braiding_quantum_gateInit 0 = none := by decide
end LeanVerify
