-- Grounded in daogate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def daogate_runUnitCostWei : Nat := 100000
def daogate_runMaxCap : Nat := 10000
def daogate_runDecimals : Nat := 18
inductive DaogateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
