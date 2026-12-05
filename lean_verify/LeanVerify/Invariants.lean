import LeanVerify.Transitions
namespace LeanVerify
def gamegate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gamegate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
