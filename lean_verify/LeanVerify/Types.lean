-- Grounded in alphasip-ai (src/AlphaSIPVault.sol, test/AlphaSIPVault.t.sol, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def alphasip_aiUnitCostWei : Nat := 100000
def alphasip_aiMaxCap : Nat := 10000
def alphasip_aiDecimals : Nat := 18
inductive AlphasipAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
