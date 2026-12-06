import LeanVerify.Invariants
namespace LeanVerify
theorem shen_kuo_ai_curve_price_nonzero (supply : Nat) :
    shen_kuo_aiCurvePrice supply > 0 := by
  unfold shen_kuo_aiCurvePrice shen_kuo_aiInitialPrice
  omega

theorem shen_kuo_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : shen_kuo_aiDisburse st caller amt = none := by
  simp [shen_kuo_aiDisburse, hAuth]

theorem shen_kuo_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : shen_kuo_aiDisburse st caller amt = none := by
  unfold shen_kuo_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
