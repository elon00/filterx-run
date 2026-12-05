import LeanVerify.Correctness
namespace LeanVerify
def filterx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filterx_runMint filterx_runInit 2 (2 * filterx_runUnitCostWei)).isSome = true := by decide
example : filterx_runMint { filterx_runInit with locked := 2 } 1 filterx_runUnitCostWei = none := by decide
example : filterx_runAcceptOwner filterx_runInit 0 = none := by decide
end LeanVerify
