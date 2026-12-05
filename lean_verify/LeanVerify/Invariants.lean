import LeanVerify.Transitions
namespace LeanVerify
def paygate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paygate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
