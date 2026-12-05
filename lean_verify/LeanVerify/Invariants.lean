import LeanVerify.Transitions
namespace LeanVerify
def escapex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escapex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
