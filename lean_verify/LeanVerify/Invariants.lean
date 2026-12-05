import LeanVerify.Transitions
namespace LeanVerify
def treatySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treatyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
