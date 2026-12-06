import LeanVerify.Security
namespace LeanVerify
theorem selene_nightly_benchmark_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : selene_nightly_benchmarkMint st amt val = some st') :
    st'.totalSupply <= selene_nightly_benchmarkMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold selene_nightly_benchmarkMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem selene_nightly_benchmark_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : selene_nightly_benchmarkMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold selene_nightly_benchmarkMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
