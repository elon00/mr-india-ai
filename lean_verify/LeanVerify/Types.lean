-- Grounded in mr-india-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def mr_india_aiUnitCostWei : Nat := 1
def mr_india_aiMaxCap : Nat := 10000
def mr_india_aiDecimals : Nat := 9
inductive MrIndiaAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
