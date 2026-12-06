import LeanVerify.Transitions
namespace LeanVerify
def giraffa_stratosphere_oracleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= giraffa_stratosphere_oracleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
