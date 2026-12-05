import LeanVerify.Invariants
namespace LeanVerify
theorem dmitri_mendeleev_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dmitri_mendeleev_aiMint st amt val = none := by
  simp [dmitri_mendeleev_aiMint, hLock]

theorem dmitri_mendeleev_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dmitri_mendeleev_aiUnitCostWei) : dmitri_mendeleev_aiMint st amt val = none := by
  unfold dmitri_mendeleev_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem dmitri_mendeleev_ai_zero_owner_rejected (st : ContractState) :
    dmitri_mendeleev_aiAcceptOwner st 0 = none := by
  simp [dmitri_mendeleev_aiAcceptOwner]
end LeanVerify
