import LeanVerify.Transitions
namespace LeanVerify
def biopassSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= biopassMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
