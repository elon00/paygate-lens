-- Grounded in paygate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paygate_lensUnitCostWei : Nat := 100000
def paygate_lensMaxCap : Nat := 10000
def paygate_lensDecimals : Nat := 18
inductive PaygateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
