-- Grounded in pulsar-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulsar_lensUnitCostWei : Nat := 100000
def pulsar_lensMaxCap : Nat := 10000
def pulsar_lensDecimals : Nat := 18
inductive PulsarLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
