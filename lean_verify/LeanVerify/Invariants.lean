import LeanVerify.Transitions
namespace LeanVerify
def spoonbill_sifting_querySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spoonbill_sifting_queryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
