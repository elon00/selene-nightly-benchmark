-- Grounded in selene-nightly-benchmark (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def selene_nightly_benchmarkUnitCostWei : Nat := 100000
def selene_nightly_benchmarkMaxCap : Nat := 10000
def selene_nightly_benchmarkDecimals : Nat := 18
inductive SeleneNightlyBenchmarkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
