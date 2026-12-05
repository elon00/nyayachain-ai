import LeanVerify.Invariants
namespace LeanVerify
theorem nyayachain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : nyayachain_aiExecute st n c sig = none := by
  simp [nyayachain_aiExecute, hP]

theorem nyayachain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    nyayachain_aiExecute st n c false = none := by
  simp [nyayachain_aiExecute]

theorem nyayachain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : nyayachain_aiExecute st n c sig = none := by
  unfold nyayachain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
