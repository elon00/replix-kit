-- Grounded in replix-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def replix_kitUnitCostWei : Nat := 100000
def replix_kitMaxCap : Nat := 10000
def replix_kitDecimals : Nat := 18
inductive ReplixKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
