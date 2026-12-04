-- Grounded in biopass (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def biopassUnitCostWei : Nat := 1
def biopassMaxCap : Nat := 10000
def biopassDecimals : Nat := 9
inductive BiopassErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
