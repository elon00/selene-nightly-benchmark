import LeanVerify.Transitions
namespace LeanVerify
def selene_nightly_benchmarkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= selene_nightly_benchmarkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
