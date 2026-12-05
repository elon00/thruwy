import LeanVerify.Transitions
namespace LeanVerify
def thruwySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thruwyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
