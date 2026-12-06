import LeanVerify.Invariants
namespace LeanVerify
theorem liquidst_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : liquidst_lensMint st amt val = none := by
  simp [liquidst_lensMint, hLock]

theorem liquidst_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * liquidst_lensUnitCostWei) : liquidst_lensMint st amt val = none := by
  unfold liquidst_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem liquidst_lens_zero_owner_rejected (st : ContractState) :
    liquidst_lensAcceptOwner st 0 = none := by
  simp [liquidst_lensAcceptOwner]
end LeanVerify
