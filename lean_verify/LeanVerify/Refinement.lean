import LeanVerify.Correctness
namespace LeanVerify
def pulsar_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulsar_lensMint pulsar_lensInit 2 (2 * pulsar_lensUnitCostWei)).isSome = true := by decide
example : pulsar_lensMint { pulsar_lensInit with locked := 2 } 1 pulsar_lensUnitCostWei = none := by decide
example : pulsar_lensAcceptOwner pulsar_lensInit 0 = none := by decide
end LeanVerify
