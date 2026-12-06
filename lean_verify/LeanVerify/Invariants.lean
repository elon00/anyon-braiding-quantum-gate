import LeanVerify.Transitions
namespace LeanVerify
def anyon_braiding_quantum_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anyon_braiding_quantum_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
