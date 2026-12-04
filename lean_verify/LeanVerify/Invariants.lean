import LeanVerify.Transitions
namespace LeanVerify
def gatezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gatezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
