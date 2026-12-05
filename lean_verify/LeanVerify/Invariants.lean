import LeanVerify.Transitions
namespace LeanVerify
def dmitri_mendeleev_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dmitri_mendeleev_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
