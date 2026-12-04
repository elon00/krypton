import LeanVerify.Transitions
namespace LeanVerify
def kryptonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kryptonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
