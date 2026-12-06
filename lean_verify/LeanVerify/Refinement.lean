import LeanVerify.Correctness
namespace LeanVerify
def liquidst_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (liquidst_lensMint liquidst_lensInit 2 (2 * liquidst_lensUnitCostWei)).isSome = true := by decide
example : liquidst_lensMint { liquidst_lensInit with locked := 2 } 1 liquidst_lensUnitCostWei = none := by decide
example : liquidst_lensAcceptOwner liquidst_lensInit 0 = none := by decide
end LeanVerify
