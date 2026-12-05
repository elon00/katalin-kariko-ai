import LeanVerify.Invariants
namespace LeanVerify
theorem katalin_kariko_ai_curve_price_nonzero (supply : Nat) :
    katalin_kariko_aiCurvePrice supply > 0 := by
  unfold katalin_kariko_aiCurvePrice katalin_kariko_aiInitialPrice
  omega

theorem katalin_kariko_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : katalin_kariko_aiDisburse st caller amt = none := by
  simp [katalin_kariko_aiDisburse, hAuth]

theorem katalin_kariko_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : katalin_kariko_aiDisburse st caller amt = none := by
  unfold katalin_kariko_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
