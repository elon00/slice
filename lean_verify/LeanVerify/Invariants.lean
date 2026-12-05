import LeanVerify.Transitions
namespace LeanVerify
def sliceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sliceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
