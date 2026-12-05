import LeanVerify.Correctness
namespace LeanVerify
def dmitri_mendeleev_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dmitri_mendeleev_aiMint dmitri_mendeleev_aiInit 2 (2 * dmitri_mendeleev_aiUnitCostWei)).isSome = true := by decide
example : dmitri_mendeleev_aiMint { dmitri_mendeleev_aiInit with locked := 2 } 1 dmitri_mendeleev_aiUnitCostWei = none := by decide
example : dmitri_mendeleev_aiAcceptOwner dmitri_mendeleev_aiInit 0 = none := by decide
end LeanVerify
