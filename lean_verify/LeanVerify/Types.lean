-- Grounded in filterx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def filterx_runUnitCostWei : Nat := 100000
def filterx_runMaxCap : Nat := 10000
def filterx_runDecimals : Nat := 18
inductive FilterxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
