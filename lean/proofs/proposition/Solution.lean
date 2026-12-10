-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Arith.LocalDold.TribonacciFourBonacci

open D5.S0.Tower.Tribonacci.Names (tribonacci tribonacci_add_three)
open D5.S3.Arith.LocalDold.TribonacciFourBonacci (dold fourBonacci goodPrimes result)
open D5.S3.Arith.LocalDold.UnimodularObstruction (pPart)

private theorem tribonacci_eq_upstream : wishpoolTribonacci = tribonacci := by
  funext n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases n with _ | _ | _ | n
    · simp [wishpoolTribonacci, tribonacci]
    · simp [wishpoolTribonacci, tribonacci]
    · simp [wishpoolTribonacci, tribonacci]
    · change wishpoolTribonacci (n + 3) = tribonacci (n + 3)
      simp only [wishpoolTribonacci, tribonacci_add_three]
      rw [ih (n + 2) (by omega), ih (n + 1) (by omega), ih n (by omega)]

private theorem fourBonacci_eq_upstream : wishpoolFourBonacci = fourBonacci := by
  funext n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rcases n with _ | _ | _ | _ | _ | n
    · simp [wishpoolFourBonacci, fourBonacci]
    · simp [wishpoolFourBonacci, fourBonacci]
    · simp [wishpoolFourBonacci, fourBonacci]
    · simp [wishpoolFourBonacci, fourBonacci]
    · simp [wishpoolFourBonacci, fourBonacci]
    · change wishpoolFourBonacci (n + 5) = fourBonacci (n + 5)
      simp only [wishpoolFourBonacci, fourBonacci]
      rw [ih (n + 4) (by omega), ih (n + 3) (by omega),
        ih (n + 2) (by omega), ih (n + 1) (by omega)]

theorem wishpool_solution : wishpool_target_prop := by
  have hTribonacci := (result tribonacci (Or.inl rfl)).1
  have hFourBonacci := (result fourBonacci (Or.inr rfl)).1
  simpa only [wishpool_target_prop, tribonacci_eq_upstream, fourBonacci_eq_upstream,
    wishpoolDoldGoodPrimes, goodPrimes, dold, pPart] using And.intro hTribonacci hFourBonacci
