import LeanVerify.Transitions
namespace LeanVerify
def carolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
