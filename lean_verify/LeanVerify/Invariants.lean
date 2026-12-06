import LeanVerify.Transitions
namespace LeanVerify
def alphasip_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= alphasip_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
