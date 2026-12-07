import LeanVerify.Transitions
namespace LeanVerify
def wheeler_delayed_choice_boxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wheeler_delayed_choice_boxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
