import LeanVerify.Transitions
namespace LeanVerify
def phantomSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= phantomMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
