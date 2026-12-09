import Mathlib

/-- The set of distinct nonempty palindromic subsequences of a word. -/
def MahalingamPandoh56.spal {α : Type*} [DecidableEq α] (w : List α) : Finset (List α) :=
  w.sublists.toFinset.filter (fun u => u ≠ [] ∧ u.reverse = u)

def MahalingamPandoh56.sp {α : Type*} [DecidableEq α] (w : List α) : ℕ :=
  (MahalingamPandoh56.spal w).card

def MahalingamPandoh56.alphabetSize {α : Type*} [DecidableEq α] (w : List α) : ℕ :=
  w.toFinset.card

def MahalingamPandoh56.maxSP (n : ℕ) : ℕ :=
  if n % 2 = 1 then 3 * 2 ^ ((n + 1) / 2 - 1) - 2 else 2 ^ (n / 2 + 1) - 2

def MahalingamPandoh56.permittedQ (n q : ℕ) : Prop :=
  if n % 2 = 1 then q = (n + 1) / 2 else q = n / 2 ∨ q = n / 2 + 1

/-- arXiv:2108.02729v1, Conjecture 5.6. The upper bound also holds for the empty word. -/
def wishpool_target_prop : Prop :=
  (∀ (α : Type) [DecidableEq α] (w : List α), MahalingamPandoh56.sp w ≤
    MahalingamPandoh56.maxSP w.length) ∧
  (∀ n q : ℕ, 1 ≤ n → MahalingamPandoh56.permittedQ n q → ∃ w : List ℕ,
    w.length = n ∧ MahalingamPandoh56.alphabetSize w = q ∧
      MahalingamPandoh56.sp w = MahalingamPandoh56.maxSP n) ∧
  (∀ (α : Type) [DecidableEq α] (w : List α), 1 ≤ w.length →
    MahalingamPandoh56.sp w = MahalingamPandoh56.maxSP w.length →
    MahalingamPandoh56.permittedQ w.length (MahalingamPandoh56.alphabetSize w))
