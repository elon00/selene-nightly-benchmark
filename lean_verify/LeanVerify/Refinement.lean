import LeanVerify.Correctness
namespace LeanVerify
def selene_nightly_benchmarkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (selene_nightly_benchmarkMint selene_nightly_benchmarkInit 2 (2 * selene_nightly_benchmarkUnitCostWei)).isSome = true := by decide
example : selene_nightly_benchmarkMint { selene_nightly_benchmarkInit with locked := 2 } 1 selene_nightly_benchmarkUnitCostWei = none := by decide
example : selene_nightly_benchmarkAcceptOwner selene_nightly_benchmarkInit 0 = none := by decide
end LeanVerify
