-- Grounded in thruwy (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thruwyUnitCostWei : Nat := 1
def thruwyMaxCap : Nat := 10000
def thruwyDecimals : Nat := 9
inductive ThruwyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
