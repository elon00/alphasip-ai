import LeanVerify.Invariants
namespace LeanVerify
theorem alphasip_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : alphasip_aiMint st amt val = none := by
  simp [alphasip_aiMint, hLock]

theorem alphasip_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * alphasip_aiUnitCostWei) : alphasip_aiMint st amt val = none := by
  unfold alphasip_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem alphasip_ai_zero_owner_rejected (st : ContractState) :
    alphasip_aiAcceptOwner st 0 = none := by
  simp [alphasip_aiAcceptOwner]
end LeanVerify
