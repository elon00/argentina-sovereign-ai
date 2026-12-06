import LeanVerify.Transitions
namespace LeanVerify
def argentina_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= argentina_sovereign_aiQuotaCap
end LeanVerify
