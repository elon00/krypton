-- Grounded in krypton (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kryptonUnitCostWei : Nat := 100000
def kryptonMaxCap : Nat := 10000
def kryptonDecimals : Nat := 18
inductive KryptonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
