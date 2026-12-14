import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [CharP K 2], ∀ n : ℕ, 0 < n → Nat.card K = 2 ^ n →
    ∀ (coeff : Fin n × Fin n → K),
      let evaluate (x : K) : K :=
        Finset.sum (Finset.univ.filter (fun e : Fin n × Fin n => e.1 < e.2))
          (fun e => coeff e * x ^ (2 ^ e.1.val + 2 ^ e.2.val))
      Function.Bijective evaluate →
        ∀ c : K, c ≠ 0 → c ≠ 1 →
          (∀ a : K, a ≠ 0 →
            Function.Bijective (fun x : K => evaluate (x + a) - c * evaluate x)) ∨
          (∀ a : K, a ≠ 0 →
            ¬ Function.Bijective (fun x : K => evaluate (x + a) - c * evaluate x))
