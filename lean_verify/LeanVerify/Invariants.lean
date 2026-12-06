import LeanVerify.Transitions
namespace LeanVerify
def safex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= safex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
