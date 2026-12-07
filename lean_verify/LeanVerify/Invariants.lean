import LeanVerify.Transitions
namespace LeanVerify
def motacilla_wagtail_pacerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= motacilla_wagtail_pacerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
