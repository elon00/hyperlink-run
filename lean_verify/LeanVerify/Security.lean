import LeanVerify.Invariants
namespace LeanVerify
theorem hyperlink_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperlink_runMint st amt val = none := by
  simp [hyperlink_runMint, hLock]

theorem hyperlink_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperlink_runUnitCostWei) : hyperlink_runMint st amt val = none := by
  unfold hyperlink_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperlink_run_zero_owner_rejected (st : ContractState) :
    hyperlink_runAcceptOwner st 0 = none := by
  simp [hyperlink_runAcceptOwner]
end LeanVerify
