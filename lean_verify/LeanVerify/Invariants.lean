import LeanVerify.Transitions
namespace LeanVerify
def typhon_storm_injectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= typhon_storm_injectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
