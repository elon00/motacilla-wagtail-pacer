import LeanVerify.Invariants
namespace LeanVerify
theorem motacilla_wagtail_pacer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : motacilla_wagtail_pacerMint st amt val = none := by
  simp [motacilla_wagtail_pacerMint, hLock]

theorem motacilla_wagtail_pacer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * motacilla_wagtail_pacerUnitCostWei) : motacilla_wagtail_pacerMint st amt val = none := by
  unfold motacilla_wagtail_pacerMint
  simp [Nat.not_le_of_lt hUnder]

theorem motacilla_wagtail_pacer_zero_owner_rejected (st : ContractState) :
    motacilla_wagtail_pacerAcceptOwner st 0 = none := by
  simp [motacilla_wagtail_pacerAcceptOwner]
end LeanVerify
