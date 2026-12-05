-- Grounded in gamegate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gamegate_lensUnitCostWei : Nat := 100000
def gamegate_lensMaxCap : Nat := 10000
def gamegate_lensDecimals : Nat := 18
inductive GamegateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
