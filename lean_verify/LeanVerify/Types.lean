-- Grounded in augurx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def augurxUnitCostWei : Nat := 100000
def augurxMaxCap : Nat := 10000
def augurxDecimals : Nat := 18
inductive AugurxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
