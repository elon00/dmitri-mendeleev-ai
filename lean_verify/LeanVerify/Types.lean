-- Grounded in dmitri-mendeleev-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def dmitri_mendeleev_aiUnitCostWei : Nat := 1
def dmitri_mendeleev_aiMaxCap : Nat := 10000
def dmitri_mendeleev_aiDecimals : Nat := 9
inductive DmitriMendeleevAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
