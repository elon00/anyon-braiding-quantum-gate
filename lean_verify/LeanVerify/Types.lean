-- Grounded in anyon-braiding-quantum-gate (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anyon_braiding_quantum_gateUnitCostWei : Nat := 100000
def anyon_braiding_quantum_gateMaxCap : Nat := 10000
def anyon_braiding_quantum_gateDecimals : Nat := 18
inductive AnyonBraidingQuantumGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
