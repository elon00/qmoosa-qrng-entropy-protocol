import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_qrng_entropy_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_qrng_entropy_protocolMint qmoosa_qrng_entropy_protocolInit 2 (2 * qmoosa_qrng_entropy_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_qrng_entropy_protocolMint { qmoosa_qrng_entropy_protocolInit with locked := 2 } 1 qmoosa_qrng_entropy_protocolUnitCostWei = none := by decide
example : qmoosa_qrng_entropy_protocolAcceptOwner qmoosa_qrng_entropy_protocolInit 0 = none := by decide
end LeanVerify
