import Mathlib

open scoped BigOperators

/-- A083345: r(n) = Sum(e/p: n=Product(p^e)), for positive n. -/
def KarttunenA378444.r (n : ℕ) : ℚ :=
  n.factorization.sum (fun p e => (e : ℚ) / (p : ℚ))

/-- The numerator in the reduced rational representation, including num(0)=0. -/
def KarttunenA378444.A083345 (n : ℕ) : ℤ := (KarttunenA378444.r n).num

/-- A378444: number of positive divisors with even A083345 value. -/
def KarttunenA378444.A378444 (n : ℕ) : ℕ :=
  (n.divisors.filter (fun d => KarttunenA378444.A083345 d % 2 = 0)).card

/-- A035263: 1 for an even number of binary trailing zeros, and 0 otherwise. -/
def KarttunenA378444.A035263 (n : ℕ) : ℕ :=
  if n.factorization 2 % 2 = 0 then 1 else 0

/-- A174273: the inverse Moebius transform of A035263. -/
def KarttunenA378444.A174273 (n : ℕ) : ℕ :=
  ∑ d ∈ n.divisors, KarttunenA378444.A035263 d

/-- A378444 FORMULA, Karttunen's unnumbered ceiling conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → KarttunenA378444.A378444 n = ⌈(KarttunenA378444.A174273 n : ℚ) / 2⌉₊
