import LeanVerify.Transitions
namespace LeanVerify
def crane_balanced_leverageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crane_balanced_leverageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
