import LeanVerify.Transitions
namespace LeanVerify
def paguroidea_hermit_migratorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paguroidea_hermit_migratorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
