-- Grounded in hyperlink-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperlink_runUnitCostWei : Nat := 100000
def hyperlink_runMaxCap : Nat := 10000
def hyperlink_runDecimals : Nat := 18
inductive HyperlinkRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
