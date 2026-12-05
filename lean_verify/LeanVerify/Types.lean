-- Grounded in nyayachain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def nyayachain_aiQuotaCap : Nat := 10000
def nyayachain_aiEpochUnit : Nat := 100000
inductive NyayachainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
