import LeanVerify.Transitions
namespace LeanVerify
def pulsar_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulsar_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
