import LeanVerify.Invariants
namespace LeanVerify
theorem safex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : safex_lensMint st amt val = none := by
  simp [safex_lensMint, hLock]

theorem safex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * safex_lensUnitCostWei) : safex_lensMint st amt val = none := by
  unfold safex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem safex_lens_zero_owner_rejected (st : ContractState) :
    safex_lensAcceptOwner st 0 = none := by
  simp [safex_lensAcceptOwner]
end LeanVerify
