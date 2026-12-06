import LeanVerify.Transitions
namespace LeanVerify
def sybilwall_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sybilwall_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
