import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_qrng_entropy_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_qrng_entropy_protocolMint st amt val = none := by
  simp [qmoosa_qrng_entropy_protocolMint, hLock]

theorem qmoosa_qrng_entropy_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_qrng_entropy_protocolUnitCostWei) : qmoosa_qrng_entropy_protocolMint st amt val = none := by
  unfold qmoosa_qrng_entropy_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_qrng_entropy_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_qrng_entropy_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_qrng_entropy_protocolAcceptOwner]
end LeanVerify
