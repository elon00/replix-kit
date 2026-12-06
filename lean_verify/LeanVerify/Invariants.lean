import LeanVerify.Transitions
namespace LeanVerify
def replix_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= replix_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
