import LeanVerify.Correctness
namespace LeanVerify
def daogate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (daogate_runMint daogate_runInit 2 (2 * daogate_runUnitCostWei)).isSome = true := by decide
example : daogate_runMint { daogate_runInit with locked := 2 } 1 daogate_runUnitCostWei = none := by decide
example : daogate_runAcceptOwner daogate_runInit 0 = none := by decide
end LeanVerify
