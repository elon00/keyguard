-- Grounded in keyguard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def keyguardUnitCostWei : Nat := 100000
def keyguardMaxCap : Nat := 10000
def keyguardDecimals : Nat := 18
inductive KeyguardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
