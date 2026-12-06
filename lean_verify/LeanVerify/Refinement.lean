import LeanVerify.Correctness
namespace LeanVerify
def alphasip_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (alphasip_aiMint alphasip_aiInit 2 (2 * alphasip_aiUnitCostWei)).isSome = true := by decide
example : alphasip_aiMint { alphasip_aiInit with locked := 2 } 1 alphasip_aiUnitCostWei = none := by decide
example : alphasip_aiAcceptOwner alphasip_aiInit 0 = none := by decide
end LeanVerify
