-- Grounded in lumen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lumenUnitCostWei : Nat := 1
def lumenMaxCap : Nat := 10000
def lumenDecimals : Nat := 9
inductive LumenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
