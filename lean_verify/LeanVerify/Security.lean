import LeanVerify.Invariants
namespace LeanVerify
theorem carl_friedrich_gauss_ai_curve_price_nonzero (supply : Nat) :
    carl_friedrich_gauss_aiCurvePrice supply > 0 := by
  unfold carl_friedrich_gauss_aiCurvePrice carl_friedrich_gauss_aiInitialPrice
  omega

theorem carl_friedrich_gauss_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : carl_friedrich_gauss_aiDisburse st caller amt = none := by
  simp [carl_friedrich_gauss_aiDisburse, hAuth]

theorem carl_friedrich_gauss_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : carl_friedrich_gauss_aiDisburse st caller amt = none := by
  unfold carl_friedrich_gauss_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
