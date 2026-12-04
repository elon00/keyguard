import LeanVerify.Transitions
namespace LeanVerify
def keyguardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= keyguardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
