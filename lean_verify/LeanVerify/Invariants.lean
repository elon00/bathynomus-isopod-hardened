import LeanVerify.Transitions
namespace LeanVerify
def bathynomus_isopod_hardenedSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bathynomus_isopod_hardenedMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
