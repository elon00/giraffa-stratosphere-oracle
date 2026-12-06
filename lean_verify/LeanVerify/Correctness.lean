import LeanVerify.Security
namespace LeanVerify
theorem giraffa_stratosphere_oracle_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : giraffa_stratosphere_oracleMint st amt val = some st') :
    st'.totalSupply <= giraffa_stratosphere_oracleMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold giraffa_stratosphere_oracleMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem giraffa_stratosphere_oracle_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : giraffa_stratosphere_oracleMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold giraffa_stratosphere_oracleMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
