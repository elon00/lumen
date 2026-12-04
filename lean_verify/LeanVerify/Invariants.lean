import LeanVerify.Transitions
namespace LeanVerify
def lumenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lumenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
