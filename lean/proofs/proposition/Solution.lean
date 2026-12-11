-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial

private theorem kurkovA126347_qBell_eq (n : ℕ) :
    kurkovA126347QBell n = D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.qBell n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simp only [kurkovA126347QBell, D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.qBell]
    | succ n =>
      simp only [kurkovA126347QBell, D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.qBell] <;>
        exact Finset.sum_congr rfl (by
          intro k _
          rw [ih (k : ℕ) k.isLt])

private theorem kurkovA126347_kurkovR_eq (n k : ℕ) :
    kurkovA126347R n k = D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.kurkovR n k := by
  induction n generalizing k with
  | zero =>
    cases k <;> simp only [kurkovA126347R, D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.kurkovR]
  | succ n ih =>
    simp only [kurkovA126347R, D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.kurkovR, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  simpa only [kurkovA126347_kurkovR_eq, kurkovA126347_qBell_eq] using
    D5.S1.Recurrence.Algebraic.KurkovReversedQBellRowPolynomial.result n
