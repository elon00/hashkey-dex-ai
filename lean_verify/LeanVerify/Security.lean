import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_dex_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_dex_aiMint st amt val = none := by
  simp [hashkey_dex_aiMint, hLock]

theorem hashkey_dex_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_dex_aiUnitCostWei) : hashkey_dex_aiMint st amt val = none := by
  unfold hashkey_dex_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_dex_ai_zero_owner_rejected (st : ContractState) :
    hashkey_dex_aiAcceptOwner st 0 = none := by
  simp [hashkey_dex_aiAcceptOwner]
end LeanVerify
