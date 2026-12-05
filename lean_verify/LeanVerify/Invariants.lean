import LeanVerify.Transitions
namespace LeanVerify
def mr_india_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mr_india_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
