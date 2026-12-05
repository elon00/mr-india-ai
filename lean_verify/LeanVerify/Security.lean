import LeanVerify.Invariants
namespace LeanVerify
theorem mr_india_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mr_india_aiMint st amt val = none := by
  simp [mr_india_aiMint, hLock]

theorem mr_india_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mr_india_aiUnitCostWei) : mr_india_aiMint st amt val = none := by
  unfold mr_india_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem mr_india_ai_zero_owner_rejected (st : ContractState) :
    mr_india_aiAcceptOwner st 0 = none := by
  simp [mr_india_aiAcceptOwner]
end LeanVerify
