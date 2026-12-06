import LeanVerify.Correctness
namespace LeanVerify
def safex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (safex_lensMint safex_lensInit 2 (2 * safex_lensUnitCostWei)).isSome = true := by decide
example : safex_lensMint { safex_lensInit with locked := 2 } 1 safex_lensUnitCostWei = none := by decide
example : safex_lensAcceptOwner safex_lensInit 0 = none := by decide
end LeanVerify
