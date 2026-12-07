import LeanVerify.Security
namespace LeanVerify
theorem anyon_braiding_quantum_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : anyon_braiding_quantum_gateMint st amt val = some st') :
    st'.totalSupply <= anyon_braiding_quantum_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold anyon_braiding_quantum_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem anyon_braiding_quantum_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : anyon_braiding_quantum_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold anyon_braiding_quantum_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
