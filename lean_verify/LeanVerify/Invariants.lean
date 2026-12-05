import LeanVerify.Transitions
namespace LeanVerify
def filterx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filterx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
