import LeanVerify.Invariants
namespace LeanVerify
theorem craig_venter_ai_curve_price_nonzero (supply : Nat) :
    craig_venter_aiCurvePrice supply > 0 := by
  unfold craig_venter_aiCurvePrice craig_venter_aiInitialPrice
  omega

theorem craig_venter_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : craig_venter_aiDisburse st caller amt = none := by
  simp [craig_venter_aiDisburse, hAuth]

theorem craig_venter_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : craig_venter_aiDisburse st caller amt = none := by
  unfold craig_venter_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
