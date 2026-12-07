import LeanVerify.Security
namespace LeanVerify
theorem bathynomus_isopod_hardened_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bathynomus_isopod_hardenedMint st amt val = some st') :
    st'.totalSupply <= bathynomus_isopod_hardenedMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bathynomus_isopod_hardenedMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bathynomus_isopod_hardened_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bathynomus_isopod_hardenedMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bathynomus_isopod_hardenedMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
