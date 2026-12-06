import LeanVerify.Transitions
namespace LeanVerify
def nyayachain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= nyayachain_aiQuotaCap
end LeanVerify
