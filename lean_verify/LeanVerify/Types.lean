-- Grounded in liquidst-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def liquidst_lensUnitCostWei : Nat := 100000
def liquidst_lensMaxCap : Nat := 10000
def liquidst_lensDecimals : Nat := 18
inductive LiquidstLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
