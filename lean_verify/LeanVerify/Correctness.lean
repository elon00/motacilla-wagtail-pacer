import LeanVerify.Security
namespace LeanVerify
theorem motacilla_wagtail_pacer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : motacilla_wagtail_pacerMint st amt val = some st') :
    st'.totalSupply <= motacilla_wagtail_pacerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold motacilla_wagtail_pacerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem motacilla_wagtail_pacer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : motacilla_wagtail_pacerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold motacilla_wagtail_pacerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
