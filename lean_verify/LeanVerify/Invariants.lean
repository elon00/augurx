import LeanVerify.Transitions
namespace LeanVerify
def augurxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= augurxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
