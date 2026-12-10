import Mathlib

open scoped ArithmeticFunction.Moebius

-- The sequences in the paper start at index 1.
def wishpoolTribonacci : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | n + 3 => wishpoolTribonacci (n + 2) + wishpoolTribonacci (n + 1) + wishpoolTribonacci n

def wishpoolFourBonacci : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 2
  | n + 5 =>
      wishpoolFourBonacci (n + 4) + wishpoolFourBonacci (n + 3) +
        wishpoolFourBonacci (n + 2) + wishpoolFourBonacci (n + 1)

def wishpoolDoldGoodPrimes (a : ℕ → ℕ) : Set ℕ :=
  {p | p.Prime ∧ ∀ n : ℕ, 0 < n →
    (n : ℤ) ∣ ∑ d ∈ n.divisors, (μ (n / d)) * ((p ^ padicValNat p (a d) : ℕ) : ℤ)}

def wishpool_target_prop : Prop :=
  wishpoolDoldGoodPrimes wishpoolTribonacci = ∅ ∧
    wishpoolDoldGoodPrimes wishpoolFourBonacci = ∅
