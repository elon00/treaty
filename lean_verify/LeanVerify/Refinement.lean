import LeanVerify.Correctness
namespace LeanVerify
def treatyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (treatyMint treatyInit 2 (2 * treatyUnitCostWei)).isSome = true := by decide
example : treatyMint { treatyInit with locked := 2 } 1 treatyUnitCostWei = none := by decide
example : treatyAcceptOwner treatyInit 0 = none := by decide
end LeanVerify
