-- Grounded in safex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def safex_lensUnitCostWei : Nat := 100000
def safex_lensMaxCap : Nat := 10000
def safex_lensDecimals : Nat := 18
inductive SafexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
