import LeanVerify.Correctness
namespace LeanVerify
def mr_india_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mr_india_aiMint mr_india_aiInit 2 (2 * mr_india_aiUnitCostWei)).isSome = true := by decide
example : mr_india_aiMint { mr_india_aiInit with locked := 2 } 1 mr_india_aiUnitCostWei = none := by decide
example : mr_india_aiAcceptOwner mr_india_aiInit 0 = none := by decide
end LeanVerify
