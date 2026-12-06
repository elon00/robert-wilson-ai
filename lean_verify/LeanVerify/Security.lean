import LeanVerify.Invariants
namespace LeanVerify
theorem robert_wilson_ai_curve_price_nonzero (supply : Nat) :
    robert_wilson_aiCurvePrice supply > 0 := by
  unfold robert_wilson_aiCurvePrice robert_wilson_aiInitialPrice
  omega

theorem robert_wilson_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : robert_wilson_aiDisburse st caller amt = none := by
  simp [robert_wilson_aiDisburse, hAuth]

theorem robert_wilson_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : robert_wilson_aiDisburse st caller amt = none := by
  unfold robert_wilson_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
