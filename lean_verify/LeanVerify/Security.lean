import LeanVerify.Invariants
namespace LeanVerify
theorem sweepnova_ai_curve_price_nonzero (supply : Nat) :
    sweepnova_aiCurvePrice supply > 0 := by
  unfold sweepnova_aiCurvePrice sweepnova_aiInitialPrice
  omega

theorem sweepnova_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : sweepnova_aiDisburse st caller amt = none := by
  simp [sweepnova_aiDisburse, hAuth]

theorem sweepnova_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : sweepnova_aiDisburse st caller amt = none := by
  unfold sweepnova_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
