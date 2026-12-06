import LeanVerify.Invariants
namespace LeanVerify
theorem selene_nightly_benchmark_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : selene_nightly_benchmarkMint st amt val = none := by
  simp [selene_nightly_benchmarkMint, hLock]

theorem selene_nightly_benchmark_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * selene_nightly_benchmarkUnitCostWei) : selene_nightly_benchmarkMint st amt val = none := by
  unfold selene_nightly_benchmarkMint
  simp [Nat.not_le_of_lt hUnder]

theorem selene_nightly_benchmark_zero_owner_rejected (st : ContractState) :
    selene_nightly_benchmarkAcceptOwner st 0 = none := by
  simp [selene_nightly_benchmarkAcceptOwner]
end LeanVerify
