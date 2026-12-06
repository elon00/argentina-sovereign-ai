import LeanVerify.Invariants
namespace LeanVerify
theorem argentina_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : argentina_sovereign_aiExecute st n c sig = none := by
  simp [argentina_sovereign_aiExecute, hP]

theorem argentina_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    argentina_sovereign_aiExecute st n c false = none := by
  simp [argentina_sovereign_aiExecute]

theorem argentina_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : argentina_sovereign_aiExecute st n c sig = none := by
  unfold argentina_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
