import LeanVerify.Correctness
namespace LeanVerify
def hyperlink_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperlink_runMint hyperlink_runInit 2 (2 * hyperlink_runUnitCostWei)).isSome = true := by decide
example : hyperlink_runMint { hyperlink_runInit with locked := 2 } 1 hyperlink_runUnitCostWei = none := by decide
example : hyperlink_runAcceptOwner hyperlink_runInit 0 = none := by decide
end LeanVerify
