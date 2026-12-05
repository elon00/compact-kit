import LeanVerify.Transitions
namespace LeanVerify
def compact_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compact_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
