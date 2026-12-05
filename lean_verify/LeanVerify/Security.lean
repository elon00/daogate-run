import LeanVerify.Invariants
namespace LeanVerify
theorem daogate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : daogate_runMint st amt val = none := by
  simp [daogate_runMint, hLock]

theorem daogate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * daogate_runUnitCostWei) : daogate_runMint st amt val = none := by
  unfold daogate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem daogate_run_zero_owner_rejected (st : ContractState) :
    daogate_runAcceptOwner st 0 = none := by
  simp [daogate_runAcceptOwner]
end LeanVerify
