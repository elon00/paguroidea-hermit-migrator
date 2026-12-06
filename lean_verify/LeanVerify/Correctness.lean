import LeanVerify.Security
namespace LeanVerify
theorem paguroidea_hermit_migrator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : paguroidea_hermit_migratorMint st amt val = some st') :
    st'.totalSupply <= paguroidea_hermit_migratorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold paguroidea_hermit_migratorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem paguroidea_hermit_migrator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : paguroidea_hermit_migratorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold paguroidea_hermit_migratorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
