import LeanVerify.Security
namespace LeanVerify
theorem treaty_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : treatyMint st amt val = some st') :
    st'.totalSupply <= treatyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold treatyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem treaty_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : treatyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold treatyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
