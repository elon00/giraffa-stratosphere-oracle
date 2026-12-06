-- Grounded in giraffa-stratosphere-oracle (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def giraffa_stratosphere_oracleUnitCostWei : Nat := 100000
def giraffa_stratosphere_oracleMaxCap : Nat := 10000
def giraffa_stratosphere_oracleDecimals : Nat := 18
inductive GiraffaStratosphereOracleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
