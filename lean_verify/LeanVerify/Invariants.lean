import LeanVerify.Transitions
namespace LeanVerify
def daogate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= daogate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
