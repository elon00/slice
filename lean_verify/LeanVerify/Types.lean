-- Grounded in slice (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sliceUnitCostWei : Nat := 1
def sliceMaxCap : Nat := 10000
def sliceDecimals : Nat := 9
inductive SliceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
