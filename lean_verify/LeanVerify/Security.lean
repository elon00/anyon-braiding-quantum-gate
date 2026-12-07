import LeanVerify.Invariants
namespace LeanVerify
theorem anyon_braiding_quantum_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anyon_braiding_quantum_gateMint st amt val = none := by
  simp [anyon_braiding_quantum_gateMint, hLock]

theorem anyon_braiding_quantum_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anyon_braiding_quantum_gateUnitCostWei) : anyon_braiding_quantum_gateMint st amt val = none := by
  unfold anyon_braiding_quantum_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem anyon_braiding_quantum_gate_zero_owner_rejected (st : ContractState) :
    anyon_braiding_quantum_gateAcceptOwner st 0 = none := by
  simp [anyon_braiding_quantum_gateAcceptOwner]
end LeanVerify
