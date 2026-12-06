import LeanVerify.Security
namespace LeanVerify
theorem liquidst_lens_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : liquidst_lensMint st amt val = some st') :
    st'.totalSupply <= liquidst_lensMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold liquidst_lensMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem liquidst_lens_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : liquidst_lensMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold liquidst_lensMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
