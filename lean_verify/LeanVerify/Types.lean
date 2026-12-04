-- Grounded in qmoosa-qrng-entropy-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_qrng_entropy_protocolUnitCostWei : Nat := 100000
def qmoosa_qrng_entropy_protocolMaxCap : Nat := 10000
def qmoosa_qrng_entropy_protocolDecimals : Nat := 18
inductive QmoosaQrngEntropyProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
