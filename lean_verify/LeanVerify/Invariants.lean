import LeanVerify.Transitions
namespace LeanVerify
def hyperlink_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperlink_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
