import LeanVerify.Security
namespace LeanVerify
theorem typhon_storm_injector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : typhon_storm_injectorMint st amt val = some st') :
    st'.totalSupply <= typhon_storm_injectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold typhon_storm_injectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem typhon_storm_injector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : typhon_storm_injectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold typhon_storm_injectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
