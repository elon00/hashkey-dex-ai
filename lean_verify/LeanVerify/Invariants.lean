import LeanVerify.Transitions
namespace LeanVerify
def hashkey_dex_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_dex_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
