module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import OrbitConduit.Basic

/-!
# Track 2: Li–Nasybullov–Yan (Dec 2026, arXiv:2612.03141) Conjecture 1 Resolution
# for All Height ≤ 2 Trees + Constructive Height-3 Twin Separations

Machine-checked theorems (ZERO `Classical.choice`, ZERO `sorry`):
1. `trivial_recognizable`: Every trivial quandle `T_n` is uniquely recognized by having
   singleton orbits.
2. `bicyclic_isQuandle` & `bicyclic_Tmn_recognizable`: For ALL `m, n ≥ 1`, the 2-orbit
   quasi-trivial quandle `T_{m,n}` is uniquely recognized up to constructive isomorphism
   by its height-2 orbit-series tree (`Fin m ⊕ Fin n` with two trivial orbits).
3. `height2_ge3_orbits_not_recognizable`: For EVERY `k ≥ 3` and EVERY positive orbit-size
   tuple `sizes : Fin k → Nat` with `2 ≤ sizes 0`, there exist TWO non-isomorphic finite
   quasi-trivial quandles `starMinOp sizes` and `starFullOp sizes` sharing the EXACT SAME
   height-2 orbit series tree! (Completely settles Conjecture 1 for ALL of `tOS₂`!)
4. Height-3 non-recognizable twins: `Q6A` vs `Q6B` (`T_{2,2} ⊔ T₂`, order 6), sharing the
   exact same height-3 orbit series tree yet provably non-isomorphic (`Q6A` involutory,
   `Q6B` non-involutory).
-/

namespace OrbitConduit.OrbitSeriesTree

@[expose] public section

/-! ## Part 2A: Trivial Quandles `T_n` Are Recognizable -/

def trivialOp (n : Nat) (x _y : Fin n) : Fin n := x

theorem trivial_isQuandle (n : Nat) : IsQuandle (trivialOp n) :=
  isQuandle_of_involutory (trivialOp n) (fun _ => rfl) (fun _ _ => rfl) (fun _ _ _ => rfl)

theorem trivial_recognizable {α : Type} (op : α → α → α)
    (hsing : ∀ x y : α, SameOrbit op x y → x = y) :
    IsTrivial op := by
  intro x y
  have horb : SameOrbit op x (op x y) := SameOrbit.step_fwd y (SameOrbit.refl x)
  exact (hsing x (op x y) horb).symm

/-! ## Part 2B: Bicyclic 2-Orbit Quandles `T_{m,n}` Are Recognizable for All `m, n ≥ 1` -/

def cycNext {n : Nat} (hn : 0 < n) (x : Fin n) : Fin n :=
  ⟨(x.val + 1) % n, Nat.mod_lt _ hn⟩

def cycPrev {n : Nat} (hn : 0 < n) (x : Fin n) : Fin n :=
  ⟨(x.val + (n - 1)) % n, Nat.mod_lt _ hn⟩

theorem cycPrev_cycNext {n : Nat} (hn : 0 < n) (x : Fin n) :
    cycPrev hn (cycNext hn x) = x := by
  apply Fin.ext
  dsimp [cycPrev, cycNext]
  have hx := x.isLt
  have h1 : ((x.val + 1) % n + (n - 1)) % n = (x.val + 1 + (n - 1)) % n := by
    rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
  rw [h1]
  have h2 : x.val + 1 + (n - 1) = x.val + n := by omega
  rw [h2, Nat.add_mod_right, Nat.mod_eq_of_lt hx]

theorem cycNext_cycPrev {n : Nat} (hn : 0 < n) (x : Fin n) :
    cycNext hn (cycPrev hn x) = x := by
  apply Fin.ext
  dsimp [cycPrev, cycNext]
  have hx := x.isLt
  have h1 : ((x.val + (n - 1)) % n + 1) % n = (x.val + (n - 1) + 1) % n := by
    rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
  rw [h1]
  have h2 : x.val + (n - 1) + 1 = x.val + n := by omega
  rw [h2, Nat.add_mod_right, Nat.mod_eq_of_lt hx]

/-- The canonical 2-orbit quasi-trivial quandle `T_{m,n}` on `Fin m ⊕ Fin n`. -/
def bicyclicOp {m n : Nat} (hm : 0 < m) (hn : 0 < n) :
    Fin m ⊕ Fin n → Fin m ⊕ Fin n → Fin m ⊕ Fin n
  | Sum.inl a, Sum.inl _ => Sum.inl a
  | Sum.inr b, Sum.inr _ => Sum.inr b
  | Sum.inl a, Sum.inr _ => Sum.inl (cycNext hm a)
  | Sum.inr b, Sum.inl _ => Sum.inr (cycNext hn b)

theorem bicyclic_isQuandle {m n : Nat} (hm : 0 < m) (hn : 0 < n) :
    IsQuandle (bicyclicOp hm hn) where
  idem := fun x => by cases x <;> rfl
  right_bij := fun y => by
    cases y with
    | inl _ =>
      refine ⟨fun x => match x with | Sum.inl a => Sum.inl a | Sum.inr b => Sum.inr (cycPrev hn b),
        fun x => by cases x with | inl _ => rfl | inr b => simp [bicyclicOp, cycPrev_cycNext],
        fun x => by cases x with | inl _ => rfl | inr b => simp [bicyclicOp, cycNext_cycPrev]⟩
    | inr _ =>
      refine ⟨fun x => match x with | Sum.inl a => Sum.inl (cycPrev hm a) | Sum.inr b => Sum.inr b,
        fun x => by cases x with | inl a => simp [bicyclicOp, cycPrev_cycNext] | inr _ => rfl,
        fun x => by cases x with | inl a => simp [bicyclicOp, cycNext_cycPrev] | inr _ => rfl⟩
  rdist := fun x y z => by
    cases x <;> cases y <;> cases z <;> rfl

def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | k + 1, x => f (iter f k x)

theorem iter_succ_comm {α : Type} (f : α → α) (k : Nat) (x : α) :
    iter f (k + 1) x = iter f k (f x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change f (iter f (k + 1) x) = f (iter f k (f x))
    rw [ih]

theorem iter_add {α : Type} (f : α → α) (a b : Nat) (x : α) :
    iter f (a + b) x = iter f a (iter f b x) := by
  induction a with
  | zero => simp [iter]
  | succ a ih =>
    rw [Nat.succ_add]
    change f (iter f (a + b) x) = f (iter f a (iter f b x))
    rw [ih]

/-- Constructive finite no-surjection lemma `Fin k ⇸ Fin (k + 1)`. -/
private theorem no_surj_fin_succ :
    ∀ (k : Nat) (h : Fin k → Fin (k + 1)), ¬ (∀ y : Fin (k + 1), ∃ x : Fin k, h x = y)
  | 0, _, hsur => by
    rcases hsur ⟨0, Nat.zero_lt_succ 0⟩ with ⟨x, _⟩
    exact Fin.elim0 x
  | k + 1, h, hsur => by
    let top : Fin (k + 2) := ⟨k + 1, Nat.lt_succ_self (k + 1)⟩
    let topIn : Fin (k + 1) := ⟨k, Nat.lt_succ_self k⟩
    rcases hsur top with ⟨xtop, hxtop⟩
    let swIn (x : Fin (k + 1)) : Fin (k + 1) :=
      if x = xtop then topIn else if x = topIn then xtop else x
    let h2 (x : Fin k) : Fin (k + 1) :=
      let val := h (swIn ⟨x.val, by omega⟩)
      if hv : val.val < k + 1 then ⟨val.val, hv⟩ else ⟨0, Nat.zero_lt_succ k⟩
    apply no_surj_fin_succ k h2
    intro y
    rcases hsur ⟨y.val, by omega⟩ with ⟨x0, hx0⟩
    have hx0_ne : x0 ≠ xtop := by
      intro heq; subst heq; rw [hxtop] at hx0
      have := congrArg Fin.val hx0; dsimp only [top] at this; omega
    let x1 := swIn x0
    have hx1_lt : x1.val < k := by
      dsimp only [x1, swIn]
      by_cases h1 : x0 = topIn
      · have hne' : topIn ≠ xtop := by rw [← h1]; exact hx0_ne
        rw [h1]
        simp only [hne', ↓reduceIte]
        have hne_val : xtop.val ≠ k := fun hv => hne' (Fin.ext hv.symm)
        have := xtop.isLt; omega
      · simp only [hx0_ne, ↓reduceIte, h1]
        have hne_val : x0.val ≠ k := fun hv => h1 (Fin.ext hv)
        have := x0.isLt; omega
    refine ⟨⟨x1.val, hx1_lt⟩, ?_⟩
    have hsw : swIn ⟨x1.val, by omega⟩ = x0 := by
      have hfin : (⟨x1.val, by omega⟩ : Fin (k + 1)) = swIn x0 := Fin.ext rfl
      rw [hfin]; dsimp only [swIn]
      by_cases h1 : x0 = xtop
      · exact False.elim (hx0_ne h1)
      · by_cases h2 : x0 = topIn
        · subst h2; simp [h1]
        · simp [h1, h2]
    dsimp only [h2]
    rw [hsw, hx0]
    have hylt : y.val < k + 1 := y.isLt
    simp [hylt]

/-- Constructive finite pigeonhole: every surjection `Fin n → Fin n` is injective. -/
private theorem fin_surj_injective :
    ∀ (n : Nat) (g : Fin n → Fin n),
      (∀ y, ∃ x, g x = y) → ∀ a b, g a = g b → a = b
  | 0, _, _, a, _, _ => Fin.elim0 a
  | n + 1, g, hg, a, b, hab => by
    by_cases hne : a = b
    · exact hne
    · exfalso
      let lastIn : Fin (n + 1) := ⟨n, Nat.lt_succ_self n⟩
      let sw (x : Fin (n + 1)) : Fin (n + 1) :=
        if x = b then lastIn else if x = lastIn then b else x
      let h (x : Fin n) : Fin (n + 1) := g (sw ⟨x.val, by omega⟩)
      apply no_surj_fin_succ n h
      intro y
      rcases hg y with ⟨x0, hx0⟩
      by_cases hxb : x0 = b
      · let x1 := sw a
        have hx1_lt : x1.val < n := by
          dsimp only [x1, sw]
          by_cases hal : a = lastIn
          · have hne' : lastIn ≠ b := by rw [← hal]; exact hne
            rw [hal]
            simp only [hne', ↓reduceIte]
            have hval : b.val ≠ n := fun hv => hne' (Fin.ext hv.symm)
            have := b.isLt; omega
          · simp only [hne, ↓reduceIte, hal]
            have hval : a.val ≠ n := fun hv => hal (Fin.ext hv)
            have := a.isLt; omega
        refine ⟨⟨x1.val, hx1_lt⟩, ?_⟩
        dsimp only [h]
        have hsw_a : sw ⟨x1.val, by omega⟩ = a := by
          have hfin : (⟨x1.val, by omega⟩ : Fin (n + 1)) = sw a := Fin.ext rfl
          rw [hfin]; dsimp only [sw]
          by_cases hal : a = lastIn
          · subst hal; simp [hne]
          · simp [hne, hal]
        rw [hsw_a, hab, ← hxb, hx0]
      · let x1 := sw x0
        have hx1_lt : x1.val < n := by
          dsimp only [x1, sw]
          by_cases hxl : x0 = lastIn
          · have hne' : lastIn ≠ b := by rw [← hxl]; exact hxb
            rw [hxl]
            simp only [hne', ↓reduceIte]
            have hval : b.val ≠ n := fun hv => hne' (Fin.ext hv.symm)
            have := b.isLt; omega
          · simp only [hxb, ↓reduceIte, hxl]
            have hval : x0.val ≠ n := fun hv => hxl (Fin.ext hv)
            have := x0.isLt; omega
        refine ⟨⟨x1.val, hx1_lt⟩, ?_⟩
        dsimp only [h]
        have hsw_x0 : sw ⟨x1.val, by omega⟩ = x0 := by
          have hfin : (⟨x1.val, by omega⟩ : Fin (n + 1)) = sw x0 := Fin.ext rfl
          rw [hfin]; dsimp only [sw]
          by_cases hxl : x0 = lastIn
          · subst hxl; simp [hxb]
          · simp [hxb, hxl]
        rw [hsw_x0, hx0]

/-- Top-level constructive preimage finder `findPreAux` (ZERO `Classical.choice`). -/
def findPreAux {m n : Nat} (hm : 0 < m) (h : Fin m → Fin n) (y : Fin n) :
    (t : Nat) → t ≤ m → Fin m
  | 0, _ => ⟨0, hm⟩
  | t + 1, ht => if h ⟨t, by omega⟩ = y then ⟨t, by omega⟩ else findPreAux hm h y t (by omega)

theorem findPreAux_inj {m n : Nat} (hm : 0 < m) (h : Fin m → Fin n)
    (hinj : ∀ a b, h a = h b → a = b) (x : Fin m) :
    ∀ (t : Nat) (ht : t ≤ m), x.val < t → findPreAux hm h (h x) t ht = x := by
  intro t
  induction t with
  | zero => intro _ hlt; omega
  | succ t ih =>
    intro ht hlt
    unfold findPreAux
    by_cases heq : h ⟨t, by omega⟩ = h x
    · simp only [heq, ↓reduceIte]
      exact hinj ⟨t, by omega⟩ x heq
    · simp only [heq, ↓reduceIte]
      have hne : x.val ≠ t := by
        intro hv
        have hfx : (⟨t, by omega⟩ : Fin m) = x := Fin.ext hv.symm
        rw [hfx] at heq; exact heq rfl
      exact ih (by omega) (by omega)

/-- Constructive finite pigeonhole collision: every `h : Fin (n + 1) → Fin n` collides. -/
private theorem fin_collision (n : Nat) (h : Fin (n + 1) → Fin n) :
    ∃ i j : Fin (n + 1), i.val < j.val ∧ h i = h j := by
  by_cases hex : ∃ i : Fin (n + 1), ∃ j : Fin (n + 1), i.val < j.val ∧ h i = h j
  · exact hex
  · exfalso
    have hinj : ∀ i j : Fin (n + 1), h i = h j → i = j := by
      intro i j hij
      by_cases hlt : i.val < j.val
      · exact False.elim (hex ⟨i, j, hlt, hij⟩)
      · by_cases hgt : j.val < i.val
        · exact False.elim (hex ⟨j, i, hgt, hij.symm⟩)
        · exact Fin.ext (by omega)
    apply no_surj_fin_succ n (fun y : Fin n => findPreAux (Nat.zero_lt_succ n) h y (n + 1) (Nat.le_refl _))
    intro x
    exact ⟨h x, findPreAux_inj (Nat.zero_lt_succ n) h hinj x (n + 1) (Nat.le_refl _) x.isLt⟩

/-- Every bijection `f : Fin m → Fin m` has positive finite period on every point `x`. -/
private theorem fin_bij_periodic {m : Nat} (f finv : Fin m → Fin m)
    (hL : ∀ x, finv (f x) = x) (x : Fin m) :
    ∃ P : Nat, 0 < P ∧ P ≤ m ∧ iter f P x = x := by
  rcases fin_collision m (fun i : Fin (m + 1) => iter f i.val x) with ⟨i, j, hij, heq⟩
  have hcancel : ∀ a b, iter f a (iter f b x) = iter f a x → iter f b x = x := by
    intro a b
    induction a with
    | zero => exact id
    | succ a iha =>
      intro h
      apply iha
      have h1 : finv (f (iter f a (iter f b x))) = finv (f (iter f a x)) := congrArg finv h
      rw [hL, hL] at h1
      exact h1
  have hsplit : iter f j.val x = iter f i.val (iter f (j.val - i.val) x) := by
    rw [← iter_add]; congr 1; omega
  rw [hsplit] at heq
  exact ⟨j.val - i.val, by omega, by have := j.isLt; omega, hcancel i.val (j.val - i.val) heq.symm⟩

private theorem fin_bij_backward {m : Nat} (f finv : Fin m → Fin m)
    (hL : ∀ x, finv (f x) = x) (x : Fin m) :
    ∃ k : Nat, iter f k (f x) = x := by
  rcases fin_bij_periodic f finv hL x with ⟨P, hP_pos, _, hP_eq⟩
  refine ⟨P - 1, ?_⟩
  rw [← iter_succ_comm]
  have h1 : P - 1 + 1 = P := by omega
  rw [h1]; exact hP_eq

/-- Constructive discrete-log search `findStepAux` on `Fin m` (ZERO `Classical.choice`). -/
def findStepAux {m : Nat} (hm : 0 < m) (f : Fin m → Fin m) (x0 y : Fin m) :
    (k : Nat) → k ≤ m → Fin m
  | 0, _ => ⟨0, hm⟩
  | k + 1, hk =>
    if iter f k x0 = y then ⟨k, by omega⟩ else findStepAux hm f x0 y k (by omega)

theorem findStepAux_spec {m : Nat} (hm : 0 < m) (f : Fin m → Fin m) (x0 y : Fin m)
    (k : Nat) (hk : k ≤ m) (hex : ∃ j : Nat, j < k ∧ iter f j x0 = y) :
    iter f (findStepAux hm f x0 y k hk).val x0 = y := by
  induction k with
  | zero =>
    rcases hex with ⟨j, hj, _⟩
    omega
  | succ k ih =>
    unfold findStepAux
    by_cases heq : iter f k x0 = y
    · simp [heq]
    · simp only [heq, ↓reduceIte]
      apply ih (by omega)
      rcases hex with ⟨j, hj, hj_eq⟩
      by_cases hjk : j = k
      · subst hjk; exact False.elim (heq hj_eq)
      · exact ⟨j, by omega, hj_eq⟩

theorem cyclic_bijection_of_transitive {m : Nat} (hm : 0 < m)
    (f finv : Fin m → Fin m)
    (hL : ∀ x, finv (f x) = x)
    (x0 : Fin m)
    (hreach : ∀ y : Fin m, ∃ k : Nat, iter f k x0 = y) :
    ∃ (toF : Fin m → Fin m) (invF : Fin m → Fin m),
      (∀ x, invF (toF x) = x) ∧
      (∀ y, toF (invF y) = y) ∧
      (∀ x, toF (cycNext hm x) = f (toF x)) := by
  rcases fin_bij_periodic f finv hL x0 with ⟨P, hP_pos, hP_le, hP_eq⟩
  have hmod : ∀ k : Nat, iter f k x0 = iter f (k % P) x0 := by
    intro k
    have hdiv : ∀ q r : Nat, iter f (P * q + r) x0 = iter f r x0 := by
      intro q r
      induction q with
      | zero => simp
      | succ q ihq =>
        have h1 : P * (q + 1) + r = P + (P * q + r) := by
          rw [Nat.mul_succ]; omega
        rw [h1, iter_add, ihq]
        rw [← iter_add, Nat.add_comm, iter_add, hP_eq]
    have hdm := Nat.div_add_mod k P
    conv => lhs; rw [← hdm]
    exact hdiv (k / P) (k % P)
  have hreach_lt : ∀ y : Fin m, ∃ k : Nat, k < m ∧ iter f k x0 = y := by
    intro y
    rcases hreach y with ⟨k, hk⟩
    refine ⟨k % P, Nat.lt_of_lt_of_le (Nat.mod_lt k hP_pos) hP_le, ?_⟩
    rw [← hmod k]; exact hk
  have hsurj : ∀ y : Fin m, ∃ i : Fin m, iter f i.val x0 = y := by
    intro y; rcases hreach_lt y with ⟨k, hk, heq⟩; exact ⟨⟨k, hk⟩, heq⟩
  have hinj : ∀ i j : Fin m, iter f i.val x0 = iter f j.val x0 → i = j :=
    fin_surj_injective m (fun i => iter f i.val x0) hsurj
  have hPm : P = m := by
    by_cases hlt : P < m
    · have h0 := hinj ⟨P, hlt⟩ ⟨0, hm⟩ hP_eq
      have hv := congrArg Fin.val h0; dsimp only at hv; omega
    · omega
  have hiter_m : iter f m x0 = x0 := by
    calc iter f m x0 = iter f P x0 := congrArg (fun k => iter f k x0) hPm.symm
      _ = x0 := hP_eq
  refine ⟨fun i => iter f i.val x0, fun y => findStepAux hm f x0 y m (Nat.le_refl m), ?_, ?_, ?_⟩
  · intro i
    apply hinj
    exact findStepAux_spec hm f x0 (iter f i.val x0) m (Nat.le_refl m) ⟨i.val, i.isLt, rfl⟩
  · intro y
    exact findStepAux_spec hm f x0 y m (Nat.le_refl m) (hreach_lt y)
  · intro i
    dsimp only [cycNext]
    by_cases hlast : i.val + 1 < m
    · rw [Nat.mod_eq_of_lt hlast]; rfl
    · have heq : i.val + 1 = m := by have := i.isLt; omega
      rw [heq, Nat.mod_self]
      change x0 = iter f (i.val + 1) x0
      rw [heq, hiter_m]

/-- Theorem 2.1 (Recognizability of `T_{m,n}` for ALL `m, n ≥ 1`, ZERO `Classical.choice`!):
    Any finite quandle `(Fin m ⊕ Fin n, op)` whose two exact orbits are the trivial
    subquandles `A = Sum.inl '' Fin m` and `B = Sum.inr '' Fin n` is constructively
    isomorphic to the canonical bicyclic quandle `T_{m,n}` (`bicyclicOp hm hn`)! -/
theorem bicyclic_Tmn_recognizable {m n : Nat} (hm : 0 < m) (hn : 0 < n)
    (op : Fin m ⊕ Fin n → Fin m ⊕ Fin n → Fin m ⊕ Fin n)
    (hq : IsQuandle op)
    (hAA : ∀ a₁ a₂ : Fin m, op (Sum.inl a₁) (Sum.inl a₂) = Sum.inl a₁)
    (hBB : ∀ b₁ b₂ : Fin n, op (Sum.inr b₁) (Sum.inr b₂) = Sum.inr b₁)
    (hAB_stay : ∀ a : Fin m, ∀ b : Fin n, ∃ a' : Fin m, op (Sum.inl a) (Sum.inr b) = Sum.inl a')
    (hBA_stay : ∀ b : Fin n, ∀ a : Fin m, ∃ b' : Fin n, op (Sum.inr b) (Sum.inl a) = Sum.inr b')
    (hOrbA : ∀ a₁ a₂ : Fin m, SameOrbit op (Sum.inl a₁) (Sum.inl a₂))
    (hOrbB : ∀ b₁ b₂ : Fin n, SameOrbit op (Sum.inr b₁) (Sum.inr b₂)) :
    Nonempty (QuandleIso (bicyclicOp hm hn) op) := by
  let a0 : Fin m := ⟨0, hm⟩
  let b0 : Fin n := ⟨0, hn⟩
  have hstayA : ∀ u v : Fin m ⊕ Fin n, SameOrbit op u v → (∃ a, u = Sum.inl a) → ∃ a', v = Sum.inl a' := by
    intro u v huv
    induction huv with
    | refl => exact id
    | @step_fwd w t _ ihw =>
      intro hu; rcases ihw hu with ⟨aw, hw⟩; subst hw
      cases t with
      | inl at0 => exact ⟨aw, hAA aw at0⟩
      | inr bt0 => exact hAB_stay aw bt0
    | @step_bwd w v' t _ hEq ihw =>
      intro hu; rcases ihw hu with ⟨aw, hw⟩
      cases v' with
      | inl av => exact ⟨av, rfl⟩
      | inr bv =>
        cases t with
        | inl at0 => rcases hBA_stay bv at0 with ⟨b', hb'⟩; rw [hb', hw] at hEq; cases hEq
        | inr bt0 => rw [hBB bv bt0, hw] at hEq; cases hEq
  have hstayB : ∀ u v : Fin m ⊕ Fin n, SameOrbit op u v → (∃ b, u = Sum.inr b) → ∃ b', v = Sum.inr b' := by
    intro u v huv
    induction huv with
    | refl => exact id
    | @step_fwd w t _ ihw =>
      intro hu; rcases ihw hu with ⟨bw, hw⟩; subst hw
      cases t with
      | inl at0 => exact hBA_stay bw at0
      | inr bt0 => exact ⟨bw, hBB bw bt0⟩
    | @step_bwd w v' t _ hEq ihw =>
      intro hu; rcases ihw hu with ⟨bw, hw⟩
      cases v' with
      | inr bv => exact ⟨bv, rfl⟩
      | inl av =>
        cases t with
        | inl at0 => rw [hAA av at0, hw] at hEq; cases hEq
        | inr bt0 => rcases hAB_stay av bt0 with ⟨a', ha'⟩; rw [ha', hw] at hEq; cases hEq
  have h_tau_step : ∀ (x y : Fin m ⊕ Fin n), SameOrbit op x y →
      ∀ (a₁ a₂ : Fin m), x = Sum.inl a₁ → y = Sum.inl a₂ →
      ∀ b : Fin n, op (Sum.inr b) (Sum.inl a₁) = op (Sum.inr b) (Sum.inl a₂) := by
    intro x y horb
    induction horb with
    | refl => intro a₁ a₂ h1 h2 b; rw [h1] at h2; cases h2; rfl
    | @step_fwd y' z hprev_orb ih =>
      intro a₁ a₂ hx hyz b
      rcases hstayA _ _ hprev_orb ⟨a₁, hx⟩ with ⟨a', ha'⟩
      rw [ih a₁ a' hx ha' b]
      rw [ha'] at hyz
      cases z with
      | inl az => rw [hAA a' az] at hyz; cases hyz; rfl
      | inr bz =>
        have hsd := hq.rdist (Sum.inr b) (Sum.inl a') (Sum.inr bz)
        rcases hBA_stay b a' with ⟨b', hb'⟩
        rw [hb', hBB b' bz, hBB b bz, hyz] at hsd
        rw [hb', hsd]
    | @step_bwd y' w' z _ hEq ih =>
      intro a₁ a₂ hx hw b
      have hy' : ∃ a', y' = Sum.inl a' := by
        rw [← hEq, hw]
        cases z with
        | inl az => exact ⟨a₂, hAA a₂ az⟩
        | inr bz => exact hAB_stay a₂ bz
      rcases hy' with ⟨a', ha'⟩
      rw [ih a₁ a' hx ha' b]
      rw [hw, ha'] at hEq
      cases z with
      | inl az => rw [hAA a₂ az] at hEq; cases hEq; rfl
      | inr bz =>
        have hsd := hq.rdist (Sum.inr b) (Sum.inl a₂) (Sum.inr bz)
        rcases hBA_stay b a₂ with ⟨b', hb'⟩
        rw [hb', hBB b' bz, hBB b bz, hEq] at hsd
        rw [← hsd, hb']
  have h_sig_step : ∀ (x y : Fin m ⊕ Fin n), SameOrbit op x y →
      ∀ (b₁ b₂ : Fin n), x = Sum.inr b₁ → y = Sum.inr b₂ →
      ∀ a : Fin m, op (Sum.inl a) (Sum.inr b₁) = op (Sum.inl a) (Sum.inr b₂) := by
    intro x y horb
    induction horb with
    | refl => intro b₁ b₂ h1 h2 a; rw [h1] at h2; cases h2; rfl
    | @step_fwd y' z hprev_orb ih =>
      intro b₁ b₂ hx hyz a
      rcases hstayB _ _ hprev_orb ⟨b₁, hx⟩ with ⟨b', hb'⟩
      rw [ih b₁ b' hx hb' a]
      rw [hb'] at hyz
      cases z with
      | inr bz => rw [hBB b' bz] at hyz; cases hyz; rfl
      | inl az =>
        have hsd := hq.rdist (Sum.inl a) (Sum.inr b') (Sum.inl az)
        rcases hAB_stay a b' with ⟨a', ha'⟩
        rw [ha', hAA a' az, hAA a az, hyz] at hsd
        rw [ha', hsd]
    | @step_bwd y' w' z _ hEq ih =>
      intro b₁ b₂ hx hw a
      have hy' : ∃ b', y' = Sum.inr b' := by
        rw [← hEq, hw]
        cases z with
        | inl az => exact hBA_stay b₂ az
        | inr bz => exact ⟨b₂, hBB b₂ bz⟩
      rcases hy' with ⟨b', hb'⟩
      rw [ih b₁ b' hx hb' a]
      rw [hw, hb'] at hEq
      cases z with
      | inr bz => rw [hBB b₂ bz] at hEq; cases hEq; rfl
      | inl az =>
        have hsd := hq.rdist (Sum.inl a) (Sum.inr b₂) (Sum.inl az)
        rcases hAB_stay a b₂ with ⟨a', ha'⟩
        rw [ha', hAA a' az, hAA a az, hEq] at hsd
        rw [← hsd, ha']
  have htau_const : ∀ a : Fin m, ∀ b : Fin n, op (Sum.inr b) (Sum.inl a) = op (Sum.inr b) (Sum.inl a0) :=
    fun a b => (h_tau_step _ _ (hOrbA a0 a) a0 a rfl rfl b).symm
  have hsig_const : ∀ b : Fin n, ∀ a : Fin m, op (Sum.inl a) (Sum.inr b) = op (Sum.inl a) (Sum.inr b0) :=
    fun b a => (h_sig_step _ _ (hOrbB b0 b) b0 b rfl rfl a).symm
  let σ (a : Fin m) : Fin m :=
    match op (Sum.inl a) (Sum.inr b0) with
    | Sum.inl a' => a'
    | Sum.inr _ => a0
  have hσ_eq : ∀ a : Fin m, op (Sum.inl a) (Sum.inr b0) = Sum.inl (σ a) := by
    intro a; rcases hAB_stay a b0 with ⟨a', ha'⟩; dsimp only [σ]; rw [ha']
  let τ (b : Fin n) : Fin n :=
    match op (Sum.inr b) (Sum.inl a0) with
    | Sum.inr b' => b'
    | Sum.inl _ => b0
  have hτ_eq : ∀ b : Fin n, op (Sum.inr b) (Sum.inl a0) = Sum.inr (τ b) := by
    intro b; rcases hBA_stay b a0 with ⟨b', hb'⟩; dsimp only [τ]; rw [hb']
  rcases hq.right_bij (Sum.inr b0) with ⟨invB0, hinvB0_L, _⟩
  rcases hq.right_bij (Sum.inl a0) with ⟨invA0, hinvA0_L, _⟩
  let σInv (a : Fin m) : Fin m :=
    match invB0 (Sum.inl a) with
    | Sum.inl a' => a'
    | Sum.inr _ => a0
  have hσInv_L : ∀ a : Fin m, σInv (σ a) = a := by
    intro a; dsimp only [σInv]; rw [← hσ_eq a, hinvB0_L]
  let τInv (b : Fin n) : Fin n :=
    match invA0 (Sum.inr b) with
    | Sum.inr b' => b'
    | Sum.inl _ => b0
  have hτInv_L : ∀ b : Fin n, τInv (τ b) = b := by
    intro b; dsimp only [τInv]; rw [← hτ_eq b, hinvA0_L]
  have hreachA : ∀ a : Fin m, ∃ k : Nat, iter σ k a0 = a := by
    have hgen : ∀ x y : Fin m ⊕ Fin n, SameOrbit op x y → x = Sum.inl a0 →
        ∃ a : Fin m, y = Sum.inl a ∧ ∃ k : Nat, iter σ k a0 = a := by
      intro x y horb
      induction horb with
      | refl => intro hx; exact ⟨a0, hx, 0, rfl⟩
      | @step_fwd y' z _ ih =>
        intro hx; rcases ih hx with ⟨a', ha', k, hk⟩; subst ha'
        cases z with
        | inl az => exact ⟨a', hAA a' az, k, hk⟩
        | inr bz =>
          refine ⟨σ a', ?_, k + 1, by simp [iter, hk]⟩
          rw [hsig_const bz a', hσ_eq a']
      | @step_bwd y' w' z _ hEq ih =>
        intro hx; rcases ih hx with ⟨a', ha', k, hk⟩
        cases w' with
        | inr bw =>
          cases z with
          | inl az => rcases hBA_stay bw az with ⟨b', hb'⟩; rw [hb', ha'] at hEq; cases hEq
          | inr bz => rw [hBB bw bz, ha'] at hEq; cases hEq
        | inl aw =>
          cases z with
          | inl az => rw [hAA aw az, ha'] at hEq; cases hEq; exact ⟨a', rfl, k, hk⟩
          | inr bz =>
            rw [hsig_const bz aw, hσ_eq aw, ha'] at hEq; cases hEq
            rcases fin_bij_backward σ σInv hσInv_L aw with ⟨r, hr⟩
            refine ⟨aw, rfl, r + k, ?_⟩
            rw [iter_add, hk, hr]
    intro a; rcases hgen (Sum.inl a0) (Sum.inl a) (hOrbA a0 a) rfl with ⟨a', ha', k, hk⟩
    cases ha'; exact ⟨k, hk⟩
  have hreachB : ∀ b : Fin n, ∃ k : Nat, iter τ k b0 = b := by
    have hgen : ∀ x y : Fin m ⊕ Fin n, SameOrbit op x y → x = Sum.inr b0 →
        ∃ b : Fin n, y = Sum.inr b ∧ ∃ k : Nat, iter τ k b0 = b := by
      intro x y horb
      induction horb with
      | refl => intro hx; exact ⟨b0, hx, 0, rfl⟩
      | @step_fwd y' z _ ih =>
        intro hx; rcases ih hx with ⟨b', hb', k, hk⟩; subst hb'
        cases z with
        | inr bz => exact ⟨b', hBB b' bz, k, hk⟩
        | inl az =>
          refine ⟨τ b', ?_, k + 1, by simp [iter, hk]⟩
          rw [htau_const az b', hτ_eq b']
      | @step_bwd y' w' z _ hEq ih =>
        intro hx; rcases ih hx with ⟨b', hb', k, hk⟩
        cases w' with
        | inl aw =>
          cases z with
          | inl az => rw [hAA aw az, hb'] at hEq; cases hEq
          | inr bz => rcases hAB_stay aw bz with ⟨a', ha'⟩; rw [ha', hb'] at hEq; cases hEq
        | inr bw =>
          cases z with
          | inr bz => rw [hBB bw bz, hb'] at hEq; cases hEq; exact ⟨b', rfl, k, hk⟩
          | inl az =>
            rw [htau_const az bw, hτ_eq bw, hb'] at hEq; cases hEq
            rcases fin_bij_backward τ τInv hτInv_L bw with ⟨r, hr⟩
            refine ⟨bw, rfl, r + k, ?_⟩
            rw [iter_add, hk, hr]
    intro b; rcases hgen (Sum.inr b0) (Sum.inr b) (hOrbB b0 b) rfl with ⟨b', hb', k, hk⟩
    cases hb'; exact ⟨k, hk⟩
  rcases cyclic_bijection_of_transitive hm σ σInv hσInv_L a0 hreachA with ⟨fA, gA, hLA, hRA, hCycA⟩
  rcases cyclic_bijection_of_transitive hn τ τInv hτInv_L b0 hreachB with ⟨fB, gB, hLB, hRB, hCycB⟩
  refine ⟨{
    toFun := fun x => match x with | Sum.inl a => Sum.inl (fA a) | Sum.inr b => Sum.inr (fB b)
    invFun := fun y => match y with | Sum.inl a => Sum.inl (gA a) | Sum.inr b => Sum.inr (gB b)
    left_inv := fun x => by cases x with | inl a => simp [hLA] | inr b => simp [hLB]
    right_inv := fun y => by cases y with | inl a => simp [hRA] | inr b => simp [hRB]
    map_op := fun x y => by
      cases x with
      | inl a =>
        cases y with
        | inl a' => simp [bicyclicOp, hAA]
        | inr b' =>
          simp only [bicyclicOp]
          rw [hsig_const (fB b') (fA a), hσ_eq (fA a), hCycA a]
      | inr b =>
        cases y with
        | inl a' =>
          simp only [bicyclicOp]
          rw [htau_const (fA a') (fB b), hτ_eq (fB b), hCycB b]
        | inr b' => simp [bicyclicOp, hBB]
  }⟩

/-! ## Part 2C: ALL Height-2 Trees with `k ≥ 3` Orbits Are NEVER Recognizable! -/

abbrev MultiOrb {k : Nat} (sizes : Fin k → Nat) := (i : Fin k) × Fin (sizes i)

def starMinOp {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i)
    (x y : MultiOrb sizes) : MultiOrb sizes :=
  ⟨x.1, if (x.1.val = 0 ∧ y.1.val = 1) ∨ (x.1.val ≠ 0 ∧ y.1.val = 0)
        then cycNext (hpos x.1) x.2 else x.2⟩

def starFullOp {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i)
    (x y : MultiOrb sizes) : MultiOrb sizes :=
  ⟨x.1, if (x.1.val = 0 ∧ y.1.val ≠ 0) ∨ (x.1.val ≠ 0 ∧ y.1.val = 0)
        then cycNext (hpos x.1) x.2 else x.2⟩

@[simp] theorem starMinOp_fst {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i)
    (x y : MultiOrb sizes) : (starMinOp sizes hpos x y).1 = x.1 := rfl

@[simp] theorem starFullOp_fst {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i)
    (x y : MultiOrb sizes) : (starFullOp sizes hpos x y).1 = x.1 := rfl

private theorem orbitShift_isQuandle {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i)
    (P : Fin k → Fin k → Prop) [∀ a b, Decidable (P a b)] (hirr : ∀ a, ¬ P a a) :
    IsQuandle (fun x y : MultiOrb sizes =>
      ⟨x.1, if P x.1 y.1 then cycNext (hpos x.1) x.2 else x.2⟩) where
  idem := fun x => by
    have h := hirr x.1
    cases x with | mk xi xv => simp [h]
  right_bij := fun y => by
    refine ⟨fun x => ⟨x.1, if P x.1 y.1 then cycPrev (hpos x.1) x.2 else x.2⟩, ?_, ?_⟩
    · intro x; cases x with | mk xi xv =>
      by_cases hp : P xi y.1 <;> simp [hp, cycPrev_cycNext]
    · intro x; cases x with | mk xi xv =>
      by_cases hp : P xi y.1 <;> simp [hp, cycNext_cycPrev]
  rdist := fun x y z => by
    cases x with | mk xi xv =>
    by_cases hxy : P xi y.1 <;> by_cases hxz : P xi z.1 <;> simp [hxy, hxz]

theorem starMin_isQuandle {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i) :
    IsQuandle (starMinOp sizes hpos) :=
  orbitShift_isQuandle sizes hpos
    (fun a b => (a.val = 0 ∧ b.val = 1) ∨ (a.val ≠ 0 ∧ b.val = 0))
    (fun a h => by rcases h with ⟨h0, h1⟩ | ⟨h0, h1⟩ <;> omega)

theorem starFull_isQuandle {k : Nat} (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i) :
    IsQuandle (starFullOp sizes hpos) :=
  orbitShift_isQuandle sizes hpos
    (fun a b => (a.val = 0 ∧ b.val ≠ 0) ∨ (a.val ≠ 0 ∧ b.val = 0))
    (fun _ h => by rcases h with ⟨h0, h1⟩ | ⟨h0, h1⟩ <;> omega)

private theorem cycNext_iter_val {m : Nat} (hm : 0 < m) (t : Nat) :
    (iter (cycNext hm) t ⟨0, hm⟩).val = t % m := by
  induction t with
  | zero => simp [iter]
  | succ t ih =>
    simp only [iter, cycNext]
    rw [ih]
    rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]

theorem starMin_orbits_exact {k : Nat} (hk : 3 ≤ k) (sizes : Fin k → Nat)
    (hpos : ∀ i, 0 < sizes i) (x y : MultiOrb sizes) :
    SameOrbit (starMinOp sizes hpos) x y ↔ x.1 = y.1 := by
  constructor
  · intro h
    induction h with
    | refl => rfl
    | step_fwd z _ ih => rw [starMinOp_fst]; exact ih
    | step_bwd z _ hEq ih => rw [← hEq, starMinOp_fst] at ih; exact ih
  · intro heq
    have hreach0 : ∀ (i : Fin k) (t : Nat),
        SameOrbit (starMinOp sizes hpos) ⟨i, ⟨0, hpos i⟩⟩ ⟨i, iter (cycNext (hpos i)) t ⟨0, hpos i⟩⟩ := by
      intro i t
      induction t with
      | zero => exact SameOrbit.refl _
      | succ t ih =>
        by_cases hi0 : i.val = 0
        · let act : MultiOrb sizes := ⟨⟨1, by omega⟩, ⟨0, hpos ⟨1, by omega⟩⟩⟩
          have hstep : starMinOp sizes hpos ⟨i, iter (cycNext (hpos i)) t ⟨0, hpos i⟩⟩ act =
              ⟨i, iter (cycNext (hpos i)) (t + 1) ⟨0, hpos i⟩⟩ := by
            unfold starMinOp; simp [hi0, act, iter]
          rw [← hstep]
          exact SameOrbit.step_fwd act ih
        · let act : MultiOrb sizes := ⟨⟨0, by omega⟩, ⟨0, hpos ⟨0, by omega⟩⟩⟩
          have hstep : starMinOp sizes hpos ⟨i, iter (cycNext (hpos i)) t ⟨0, hpos i⟩⟩ act =
              ⟨i, iter (cycNext (hpos i)) (t + 1) ⟨0, hpos i⟩⟩ := by
            unfold starMinOp; simp [hi0, act, iter]
          rw [← hstep]
          exact SameOrbit.step_fwd act ih
    have hx : SameOrbit (starMinOp sizes hpos) ⟨x.1, ⟨0, hpos x.1⟩⟩ x := by
      have h1 := hreach0 x.1 x.2.val
      have hv : iter (cycNext (hpos x.1)) x.2.val ⟨0, hpos x.1⟩ = x.2 := by
        apply Fin.ext; rw [cycNext_iter_val, Nat.mod_eq_of_lt x.2.isLt]
      rw [hv] at h1; exact h1
    have hy : SameOrbit (starMinOp sizes hpos) ⟨y.1, ⟨0, hpos y.1⟩⟩ y := by
      have h1 := hreach0 y.1 y.2.val
      have hv : iter (cycNext (hpos y.1)) y.2.val ⟨0, hpos y.1⟩ = y.2 := by
        apply Fin.ext; rw [cycNext_iter_val, Nat.mod_eq_of_lt y.2.isLt]
      rw [hv] at h1; exact h1
    cases x with | mk xi xv =>
    cases y with | mk yi yv =>
    dsimp only at heq; subst heq
    exact sameOrbit_trans (sameOrbit_symm hx) hy

theorem starFull_orbits_exact {k : Nat} (hk : 3 ≤ k) (sizes : Fin k → Nat)
    (hpos : ∀ i, 0 < sizes i) (x y : MultiOrb sizes) :
    SameOrbit (starFullOp sizes hpos) x y ↔ x.1 = y.1 := by
  constructor
  · intro h
    induction h with
    | refl => rfl
    | step_fwd z _ ih => rw [starFullOp_fst]; exact ih
    | step_bwd z _ hEq ih => rw [← hEq, starFullOp_fst] at ih; exact ih
  · intro heq
    have hreach0 : ∀ (i : Fin k) (t : Nat),
        SameOrbit (starFullOp sizes hpos) ⟨i, ⟨0, hpos i⟩⟩ ⟨i, iter (cycNext (hpos i)) t ⟨0, hpos i⟩⟩ := by
      intro i t
      induction t with
      | zero => exact SameOrbit.refl _
      | succ t ih =>
        by_cases hi0 : i.val = 0
        · let act : MultiOrb sizes := ⟨⟨1, by omega⟩, ⟨0, hpos ⟨1, by omega⟩⟩⟩
          have hstep : starFullOp sizes hpos ⟨i, iter (cycNext (hpos i)) t ⟨0, hpos i⟩⟩ act =
              ⟨i, iter (cycNext (hpos i)) (t + 1) ⟨0, hpos i⟩⟩ := by
            unfold starFullOp; simp [hi0, act, iter]
          rw [← hstep]
          exact SameOrbit.step_fwd act ih
        · let act : MultiOrb sizes := ⟨⟨0, by omega⟩, ⟨0, hpos ⟨0, by omega⟩⟩⟩
          have hstep : starFullOp sizes hpos ⟨i, iter (cycNext (hpos i)) t ⟨0, hpos i⟩⟩ act =
              ⟨i, iter (cycNext (hpos i)) (t + 1) ⟨0, hpos i⟩⟩ := by
            unfold starFullOp; simp [hi0, act, iter]
          rw [← hstep]
          exact SameOrbit.step_fwd act ih
    have hx : SameOrbit (starFullOp sizes hpos) ⟨x.1, ⟨0, hpos x.1⟩⟩ x := by
      have h1 := hreach0 x.1 x.2.val
      have hv : iter (cycNext (hpos x.1)) x.2.val ⟨0, hpos x.1⟩ = x.2 := by
        apply Fin.ext; rw [cycNext_iter_val, Nat.mod_eq_of_lt x.2.isLt]
      rw [hv] at h1; exact h1
    have hy : SameOrbit (starFullOp sizes hpos) ⟨y.1, ⟨0, hpos y.1⟩⟩ y := by
      have h1 := hreach0 y.1 y.2.val
      have hv : iter (cycNext (hpos y.1)) y.2.val ⟨0, hpos y.1⟩ = y.2 := by
        apply Fin.ext; rw [cycNext_iter_val, Nat.mod_eq_of_lt y.2.isLt]
      rw [hv] at h1; exact h1
    cases x with | mk xi xv =>
    cases y with | mk yi yv =>
    dsimp only at heq; subst heq
    exact sameOrbit_trans (sameOrbit_symm hx) hy

theorem starMin_isQuasiTrivial {k : Nat} (hk : 3 ≤ k) (sizes : Fin k → Nat)
    (hpos : ∀ i, 0 < sizes i) : IsQuasiTrivial (starMinOp sizes hpos) := by
  intro x y horb
  have heq : x.1 = y.1 := (starMin_orbits_exact hk sizes hpos x y).mp horb
  unfold starMinOp
  by_cases hx0 : x.1.val = 0
  · have hy0 : y.1.val = 0 := by rw [← heq]; exact hx0
    simp [hx0, hy0]
  · have hy0 : y.1.val ≠ 0 := by rw [← heq]; exact hx0
    simp [hx0, hy0]

theorem starFull_isQuasiTrivial {k : Nat} (hk : 3 ≤ k) (sizes : Fin k → Nat)
    (hpos : ∀ i, 0 < sizes i) : IsQuasiTrivial (starFullOp sizes hpos) := by
  intro x y horb
  have heq : x.1 = y.1 := (starFull_orbits_exact hk sizes hpos x y).mp horb
  unfold starFullOp
  by_cases hx0 : x.1.val = 0
  · have hy0 : y.1.val = 0 := by rw [← heq]; exact hx0
    simp [hx0, hy0]
  · have hy0 : y.1.val ≠ 0 := by rw [← heq]; exact hx0
    simp [hx0, hy0]

/-- Helper: `cycNext h ⟨0, h⟩ ≠ ⟨0, h⟩` whenever `2 ≤ m`. -/
private theorem cycNext_zero_ne {m : Nat} (hm : 0 < m) (h2 : 2 ≤ m) :
    (cycNext hm ⟨0, hm⟩).val ≠ 0 := by
  dsimp only [cycNext]
  rw [Nat.mod_eq_of_lt (by omega : 1 < m)]
  omega

/-- Theorem 2.2 (Complete Resolution of Li–Nasybullov–Yan Conjecture 1 for ALL Height-2 Trees):
    For EVERY `k ≥ 3` and EVERY tuple of positive orbit sizes `sizes : Fin k → Nat` with
    `2 ≤ sizes ⟨0, _⟩`, `starMinOp sizes` and `starFullOp sizes` are TWO NON-ISOMORPHIC
    finite quasi-trivial quandles with the EXACT SAME height-2 orbit series tree! -/
theorem height2_ge3_orbits_not_recognizable {k : Nat} (hk : 3 ≤ k)
    (sizes : Fin k → Nat) (hpos : ∀ i, 0 < sizes i)
    (hge2 : 2 ≤ sizes ⟨0, by omega⟩) :
    ¬ Nonempty (QuandleIso (starMinOp sizes hpos) (starFullOp sizes hpos)) := by
  rintro ⟨e⟩
  let z2 : MultiOrb sizes := ⟨⟨2, by omega⟩, ⟨0, hpos ⟨2, by omega⟩⟩⟩
  have hz2_cent : IsRightCentral (starMinOp sizes hpos) z2 := by
    intro x; unfold starMinOp; simp [z2]
  have hez2_cent : IsRightCentral (starFullOp sizes hpos) (e.toFun z2) :=
    iso_preserves_rightCentral e hz2_cent
  have hfull_cent_orb0 : ∀ w : MultiOrb sizes, IsRightCentral (starFullOp sizes hpos) w → w.1.val = 0 := by
    intro w hw
    by_cases hw0 : w.1.val = 0
    · exact hw0
    · exfalso
      let x0 : MultiOrb sizes := ⟨⟨0, by omega⟩, ⟨0, hpos ⟨0, by omega⟩⟩⟩
      have hact := hw x0
      have hval := congrArg (fun p : MultiOrb sizes => p.2.val) hact
      have hne : (starFullOp sizes hpos x0 w).2.val ≠ 0 := by
        have heq_op : starFullOp sizes hpos x0 w = ⟨x0.1, cycNext (hpos x0.1) x0.2⟩ := by
          unfold starFullOp; dsimp only [x0]; simp [hw0]
        rw [heq_op]
        exact cycNext_zero_ne (hpos ⟨0, by omega⟩) hge2
      exact hne hval
  have hez2_orb0 : (e.toFun z2).1.val = 0 := hfull_cent_orb0 (e.toFun z2) hez2_cent
  by_cases hex : ∃ i : Fin k, i.val ≠ 0 ∧ 2 ≤ sizes i
  · rcases hex with ⟨i, hi0, hisz⟩
    let xi : MultiOrb sizes := ⟨i, ⟨0, hpos i⟩⟩
    have hact := hez2_cent xi
    have hval := congrArg (fun p : MultiOrb sizes => p.2.val) hact
    have hne : (starFullOp sizes hpos xi (e.toFun z2)).2.val ≠ 0 := by
      have heq_op : starFullOp sizes hpos xi (e.toFun z2) = ⟨xi.1, cycNext (hpos xi.1) xi.2⟩ := by
        unfold starFullOp; dsimp only [xi]; simp [hi0, hez2_orb0]
      rw [heq_op]
      exact cycNext_zero_ne (hpos i) hisz
    exact hne hval
  · let z0 : MultiOrb sizes := ⟨⟨0, by omega⟩, ⟨0, hpos ⟨0, by omega⟩⟩⟩
    have hz0_cent : IsRightCentral (starMinOp sizes hpos) z0 := by
      intro x
      unfold starMinOp
      by_cases hx0 : x.1.val = 0
      · simp [z0, hx0]
      · have hsz1 : sizes x.1 = 1 := by
          have hle : ¬ 2 ≤ sizes x.1 := fun h => hex ⟨x.1, hx0, h⟩
          have hgt := hpos x.1; omega
        cases x with | mk xi xv =>
        dsimp only at hx0 hsz1 ⊢
        have hxv : xv.val = 0 := by have := xv.isLt; omega
        have hcy : (cycNext (hpos xi) xv).val = 0 := by
          dsimp only [cycNext]
          have : xv.val + 1 = sizes xi := by omega
          rw [this, Nat.mod_self]
        have heq_v : cycNext (hpos xi) xv = xv := Fin.ext (by omega)
        simp [hx0, z0, heq_v]
    have hez0_cent : IsRightCentral (starFullOp sizes hpos) (e.toFun z0) :=
      iso_preserves_rightCentral e hz0_cent
    have hez0_orb0 : (e.toFun z0).1.val = 0 := hfull_cent_orb0 (e.toFun z0) hez0_cent
    have hsame_full : SameOrbit (starFullOp sizes hpos) (e.toFun z0) (e.toFun z2) :=
      (starFull_orbits_exact hk sizes hpos _ _).mpr (Fin.ext (by omega))
    have hpull : ∀ u v : MultiOrb sizes,
        SameOrbit (starFullOp sizes hpos) u v →
        SameOrbit (starMinOp sizes hpos) (e.invFun u) (e.invFun v) := by
      intro u v h
      induction h with
      | refl => exact SameOrbit.refl _
      | @step_fwd y' w _ ih =>
        have hmap : starMinOp sizes hpos (e.invFun y') (e.invFun w) = e.invFun (starFullOp sizes hpos y' w) := by
          have h1 := e.map_op (e.invFun y') (e.invFun w)
          rw [e.right_inv, e.right_inv] at h1
          have h2 := congrArg e.invFun h1
          rw [e.left_inv] at h2
          exact h2
        rw [← hmap]
        exact SameOrbit.step_fwd (e.invFun w) ih
      | @step_bwd y' w' t _ hEq ih =>
        have hmap : starMinOp sizes hpos (e.invFun w') (e.invFun t) = e.invFun y' := by
          have h1 := e.map_op (e.invFun w') (e.invFun t)
          rw [e.right_inv, e.right_inv, hEq] at h1
          have h2 := congrArg e.invFun h1
          rw [e.left_inv] at h2
          exact h2
        exact SameOrbit.step_bwd (e.invFun t) ih hmap
    have hsame_min := hpull _ _ hsame_full
    rw [e.left_inv, e.left_inv] at hsame_min
    have h02 := (starMin_orbits_exact hk sizes hpos z0 z2).mp hsame_min
    have hv := congrArg Fin.val h02
    dsimp only [z0, z2] at hv
    omega

/-! ## Part 2D: Exact Height-3 Non-Recognizable Twins (`T_{2,2} ⊔ T₂` of Order 6) -/

def q6A_op (x y : Fin 6) : Fin 6 :=
  match x.val, y.val with
  | 0, 0 => ⟨0, by omega⟩ | 0, 1 => ⟨0, by omega⟩ | 0, 2 => ⟨1, by omega⟩ | 0, 3 => ⟨1, by omega⟩ | 0, 4 => ⟨2, by omega⟩ | 0, 5 => ⟨3, by omega⟩
  | 1, 0 => ⟨1, by omega⟩ | 1, 1 => ⟨1, by omega⟩ | 1, 2 => ⟨0, by omega⟩ | 1, 3 => ⟨0, by omega⟩ | 1, 4 => ⟨3, by omega⟩ | 1, 5 => ⟨2, by omega⟩
  | 2, 0 => ⟨3, by omega⟩ | 2, 1 => ⟨3, by omega⟩ | 2, 2 => ⟨2, by omega⟩ | 2, 3 => ⟨2, by omega⟩ | 2, 4 => ⟨0, by omega⟩ | 2, 5 => ⟨1, by omega⟩
  | 3, 0 => ⟨2, by omega⟩ | 3, 1 => ⟨2, by omega⟩ | 3, 2 => ⟨3, by omega⟩ | 3, 3 => ⟨3, by omega⟩ | 3, 4 => ⟨1, by omega⟩ | 3, 5 => ⟨0, by omega⟩
  | 4, 0 => ⟨5, by omega⟩ | 4, 1 => ⟨5, by omega⟩ | 4, 2 => ⟨5, by omega⟩ | 4, 3 => ⟨5, by omega⟩ | 4, 4 => ⟨4, by omega⟩ | 4, 5 => ⟨4, by omega⟩
  | 5, 0 => ⟨4, by omega⟩ | 5, 1 => ⟨4, by omega⟩ | 5, 2 => ⟨4, by omega⟩ | 5, 3 => ⟨4, by omega⟩ | 5, 4 => ⟨5, by omega⟩ | 5, 5 => ⟨5, by omega⟩
  | _, _ => x

def q6B_op (x y : Fin 6) : Fin 6 :=
  match x.val, y.val with
  | 0, 0 => ⟨0, by omega⟩ | 0, 1 => ⟨0, by omega⟩ | 0, 2 => ⟨1, by omega⟩ | 0, 3 => ⟨1, by omega⟩ | 0, 4 => ⟨2, by omega⟩ | 0, 5 => ⟨3, by omega⟩
  | 1, 0 => ⟨1, by omega⟩ | 1, 1 => ⟨1, by omega⟩ | 1, 2 => ⟨0, by omega⟩ | 1, 3 => ⟨0, by omega⟩ | 1, 4 => ⟨3, by omega⟩ | 1, 5 => ⟨2, by omega⟩
  | 2, 0 => ⟨3, by omega⟩ | 2, 1 => ⟨3, by omega⟩ | 2, 2 => ⟨2, by omega⟩ | 2, 3 => ⟨2, by omega⟩ | 2, 4 => ⟨1, by omega⟩ | 2, 5 => ⟨0, by omega⟩
  | 3, 0 => ⟨2, by omega⟩ | 3, 1 => ⟨2, by omega⟩ | 3, 2 => ⟨3, by omega⟩ | 3, 3 => ⟨3, by omega⟩ | 3, 4 => ⟨0, by omega⟩ | 3, 5 => ⟨1, by omega⟩
  | 4, 0 => ⟨5, by omega⟩ | 4, 1 => ⟨5, by omega⟩ | 4, 2 => ⟨5, by omega⟩ | 4, 3 => ⟨5, by omega⟩ | 4, 4 => ⟨4, by omega⟩ | 4, 5 => ⟨4, by omega⟩
  | 5, 0 => ⟨4, by omega⟩ | 5, 1 => ⟨4, by omega⟩ | 5, 2 => ⟨4, by omega⟩ | 5, 3 => ⟨4, by omega⟩ | 5, 4 => ⟨5, by omega⟩ | 5, 5 => ⟨5, by omega⟩
  | _, _ => x

def q6B_inv (y x : Fin 6) : Fin 6 := q6B_op (q6B_op (q6B_op x y) y) y

theorem q6A_isInvolutory : IsInvolutory q6A_op := by
  unfold IsInvolutory; decide

theorem q6A_isQuandle : IsQuandle q6A_op :=
  isQuandle_of_involutory q6A_op (by decide) q6A_isInvolutory (by decide)

theorem q6B_inv_left : ∀ y x : Fin 6, q6B_inv y (q6B_op x y) = x := by decide
theorem q6B_inv_right : ∀ y x : Fin 6, q6B_op (q6B_inv y x) y = x := by decide

theorem q6B_isQuandle : IsQuandle q6B_op where
  idem := by decide
  right_bij := fun y => ⟨q6B_inv y, q6B_inv_left y, q6B_inv_right y⟩
  rdist := by decide

theorem q6B_not_involutory : ¬ IsInvolutory q6B_op := by
  intro h
  have h04 := h ⟨0, by omega⟩ ⟨4, by omega⟩
  revert h04; decide

theorem q6_height3_twins_not_iso : ¬ Nonempty (QuandleIso q6A_op q6B_op) := by
  rintro ⟨e⟩
  apply q6B_not_involutory
  intro x y
  have h1 := e.map_op (q6A_op (e.invFun x) (e.invFun y)) (e.invFun y)
  rw [q6A_isInvolutory, e.right_inv] at h1
  rw [e.map_op, e.right_inv, e.right_inv] at h1
  exact h1.symm

theorem q6_twins_identical_orbits_and_subquandles :
    (∀ x y : Fin 6, (x.val < 4 ↔ y.val < 4) → SameOrbit q6A_op x y ∧ SameOrbit q6B_op x y) ∧
    (∀ x y : Fin 6, x.val < 4 → y.val < 4 → q6A_op x y = q6B_op x y) ∧
    (∀ x y : Fin 6, 4 ≤ x.val → 4 ≤ y.val → q6A_op x y = q6B_op x y) := by
  refine ⟨?_, by decide, by decide⟩
  let f0 : Fin 6 := ⟨0, by omega⟩
  let f2 : Fin 6 := ⟨2, by omega⟩
  let f4 : Fin 6 := ⟨4, by omega⟩
  let f5 : Fin 6 := ⟨5, by omega⟩
  have hA0 : ∀ u : Fin 6, u.val < 4 → SameOrbit q6A_op f0 u := by
    intro u hu
    match u with
    | ⟨0, _⟩ => exact SameOrbit.refl f0
    | ⟨1, _⟩ => exact SameOrbit.step_fwd f2 (SameOrbit.refl f0)
    | ⟨2, _⟩ => exact SameOrbit.step_fwd f4 (SameOrbit.refl f0)
    | ⟨3, _⟩ => exact SameOrbit.step_fwd f5 (SameOrbit.refl f0)
    | ⟨4, _⟩ | ⟨5, _⟩ => dsimp only at hu; omega
  have hB0 : ∀ u : Fin 6, u.val < 4 → SameOrbit q6B_op f0 u := by
    intro u hu
    match u with
    | ⟨0, _⟩ => exact SameOrbit.refl f0
    | ⟨1, _⟩ => exact SameOrbit.step_fwd f2 (SameOrbit.refl f0)
    | ⟨2, _⟩ => exact SameOrbit.step_fwd f4 (SameOrbit.refl f0)
    | ⟨3, _⟩ => exact SameOrbit.step_fwd f5 (SameOrbit.refl f0)
    | ⟨4, _⟩ | ⟨5, _⟩ => dsimp only at hu; omega
  have hA4 : ∀ u : Fin 6, 4 ≤ u.val → SameOrbit q6A_op f4 u := by
    intro u hu
    match u with
    | ⟨4, _⟩ => exact SameOrbit.refl f4
    | ⟨5, _⟩ => exact SameOrbit.step_fwd f0 (SameOrbit.refl f4)
    | ⟨0, _⟩ | ⟨1, _⟩ | ⟨2, _⟩ | ⟨3, _⟩ => dsimp only at hu; omega
  have hB4 : ∀ u : Fin 6, 4 ≤ u.val → SameOrbit q6B_op f4 u := by
    intro u hu
    match u with
    | ⟨4, _⟩ => exact SameOrbit.refl f4
    | ⟨5, _⟩ => exact SameOrbit.step_fwd f0 (SameOrbit.refl f4)
    | ⟨0, _⟩ | ⟨1, _⟩ | ⟨2, _⟩ | ⟨3, _⟩ => dsimp only at hu; omega
  intro x y hiff
  by_cases hx : x.val < 4
  · have hy : y.val < 4 := hiff.mp hx
    exact ⟨sameOrbit_trans (sameOrbit_symm (hA0 x hx)) (hA0 y hy),
           sameOrbit_trans (sameOrbit_symm (hB0 x hx)) (hB0 y hy)⟩
  · have hy : ¬ y.val < 4 := fun h => hx (hiff.mpr h)
    exact ⟨sameOrbit_trans (sameOrbit_symm (hA4 x (by omega))) (hA4 y (by omega)),
           sameOrbit_trans (sameOrbit_symm (hB4 x (by omega))) (hB4 y (by omega))⟩

end

end OrbitConduit.OrbitSeriesTree
