import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_qrng_entropy_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_qrng_entropy_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
