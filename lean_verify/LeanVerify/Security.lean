import LeanVerify.Invariants
namespace LeanVerify
theorem giraffa_stratosphere_oracle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : giraffa_stratosphere_oracleMint st amt val = none := by
  simp [giraffa_stratosphere_oracleMint, hLock]

theorem giraffa_stratosphere_oracle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * giraffa_stratosphere_oracleUnitCostWei) : giraffa_stratosphere_oracleMint st amt val = none := by
  unfold giraffa_stratosphere_oracleMint
  simp [Nat.not_le_of_lt hUnder]

theorem giraffa_stratosphere_oracle_zero_owner_rejected (st : ContractState) :
    giraffa_stratosphere_oracleAcceptOwner st 0 = none := by
  simp [giraffa_stratosphere_oracleAcceptOwner]
end LeanVerify
