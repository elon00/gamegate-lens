import LeanVerify.Invariants
namespace LeanVerify
theorem gamegate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gamegate_lensMint st amt val = none := by
  simp [gamegate_lensMint, hLock]

theorem gamegate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gamegate_lensUnitCostWei) : gamegate_lensMint st amt val = none := by
  unfold gamegate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem gamegate_lens_zero_owner_rejected (st : ContractState) :
    gamegate_lensAcceptOwner st 0 = none := by
  simp [gamegate_lensAcceptOwner]
end LeanVerify
