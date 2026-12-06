import LeanVerify.Correctness
namespace LeanVerify
def paygate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paygate_lensMint paygate_lensInit 2 (2 * paygate_lensUnitCostWei)).isSome = true := by decide
example : paygate_lensMint { paygate_lensInit with locked := 2 } 1 paygate_lensUnitCostWei = none := by decide
example : paygate_lensAcceptOwner paygate_lensInit 0 = none := by decide
end LeanVerify
