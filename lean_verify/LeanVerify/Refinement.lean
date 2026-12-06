import LeanVerify.Correctness
namespace LeanVerify
def giraffa_stratosphere_oracleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (giraffa_stratosphere_oracleMint giraffa_stratosphere_oracleInit 2 (2 * giraffa_stratosphere_oracleUnitCostWei)).isSome = true := by decide
example : giraffa_stratosphere_oracleMint { giraffa_stratosphere_oracleInit with locked := 2 } 1 giraffa_stratosphere_oracleUnitCostWei = none := by decide
example : giraffa_stratosphere_oracleAcceptOwner giraffa_stratosphere_oracleInit 0 = none := by decide
end LeanVerify
