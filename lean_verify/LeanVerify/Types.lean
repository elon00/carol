-- Grounded in carol (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carolUnitCostWei : Nat := 1
def carolMaxCap : Nat := 10000
def carolDecimals : Nat := 9
inductive CarolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
