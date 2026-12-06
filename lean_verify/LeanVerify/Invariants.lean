import LeanVerify.Transitions
namespace LeanVerify
def liquidst_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= liquidst_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
