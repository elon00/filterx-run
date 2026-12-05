import LeanVerify.Invariants
namespace LeanVerify
theorem filterx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filterx_runMint st amt val = none := by
  simp [filterx_runMint, hLock]

theorem filterx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filterx_runUnitCostWei) : filterx_runMint st amt val = none := by
  unfold filterx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem filterx_run_zero_owner_rejected (st : ContractState) :
    filterx_runAcceptOwner st 0 = none := by
  simp [filterx_runAcceptOwner]
end LeanVerify
