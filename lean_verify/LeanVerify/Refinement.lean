import LeanVerify.Correctness
namespace LeanVerify
def biopassInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (biopassMint biopassInit 2 (2 * biopassUnitCostWei)).isSome = true := by decide
example : biopassMint { biopassInit with locked := 2 } 1 biopassUnitCostWei = none := by decide
example : biopassAcceptOwner biopassInit 0 = none := by decide
end LeanVerify
