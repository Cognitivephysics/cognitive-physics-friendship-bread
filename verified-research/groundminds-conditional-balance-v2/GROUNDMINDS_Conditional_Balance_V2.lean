import Mathlib

set_option maxHeartbeats 1000000

-- GROUNDMINDS: focused companion to Conditional Balance in Cognitive Physics.
-- Extracted MR14–MR16 from V041; two MR13-dependent results omitted.
-- Original declaration bodies retained. Article wrapper added below.
-- Source extraction and wrapper require independent Lean replay.

-- MR14: CARDINALITY COMPRESSION AND DISCOVERY
namespace Groundminds.MR14

-- Only positive candidate counts have the intended interpretation.
-- Using a difference of logs makes the chain law algebraically exact.
noncomputable def compression (N m : ℝ) : ℝ :=
  Real.logb 10 N - Real.logb 10 m

-- 082: Agreement with the original base-ten ratio definition.
theorem compression_ratio (N m : ℝ)
    (hN : 0 < N) (hm : 0 < m) :
    compression N m = Real.logb 10 (N/m) := by
  unfold compression
  rw [Real.logb_div (ne_of_gt hN) (ne_of_gt hm)]

-- 083: No elimination, no compression.
theorem compression_self (N : ℝ) : compression N N = 0 := by
  unfold compression
  ring

-- 084: Compression gains compose exactly.
theorem compression_chain (N m k : ℝ) :
    compression N m + compression m k = compression N k := by
  unfold compression
  ring

-- 085: Smaller nonempty candidate sets give larger compression.
theorem compression_mono (N m k : ℝ)
    (hk : 0 < k) (hkm : k ≤ m) :
    compression N m ≤ compression N k := by
  have h := Real.logb_le_logb_of_le (b := 10)
    (by norm_num) hk hkm
  unfold compression
  linarith only [h]

-- 086: Strict reduction gives strictly positive gain.
theorem compression_strict (N m k : ℝ)
    (hk : 0 < k) (hkm : k < m) :
    compression N m < compression N k := by
  have h := Real.logb_lt_logb (b := 10)
    (by norm_num) hk hkm
  unfold compression
  linarith only [h]

-- 087: For a nonempty subset of a finite hypothesis class,
-- compression lies between zero and log10 of the initial count.
theorem compression_bounds (N m : ℝ)
    (hm : 1 ≤ m) (hsub : m ≤ N) :
    0 ≤ compression N m ∧ compression N m ≤ Real.logb 10 N := by
  have hmp : 0 < m := by linarith
  have hlo := compression_mono N N m hmp hsub
  rw [compression_self] at hlo
  have hhi : 0 ≤ Real.logb 10 m :=
    Real.logb_nonneg (by norm_num) hm
  refine ⟨hlo, ?_⟩
  unfold compression
  linarith only [hhi]

-- 088: Exact lower bound when at least one hypothesis is removed.
theorem one_step_gain (N m k : ℝ)
    (hk : 0 < k) (hstep : k + 1 ≤ m) :
    Real.logb 10 (m/(m-1)) ≤
      compression N k - compression N m := by
  have hm : 0 < m := by linarith
  have hm1 : 0 < m-1 := by linarith
  have hkm : k ≤ m-1 := by linarith
  have hmono := compression_mono m (m-1) k hk hkm
  rw [compression_ratio m (m-1) hm hm1] at hmono
  have hchain := compression_chain N m k
  linarith only [hmono, hchain]

-- 091: On positive cardinalities, equal compression means equal counts.
theorem compression_equal_iff (N m k : ℝ)
    (hm : 0 < m) (hk : 0 < k) :
    compression N m = compression N k ↔ m = k := by
  constructor
  · intro h
    rcases lt_trichotomy m k with hlt | heq | hgt
    · have hc := compression_strict N k m hm hlt
      linarith only [hc, h]
    · exact heq
    · have hc := compression_strict N m k hk hgt
      linarith only [hc, h]
  · intro h
    rw [h]

-- 092: Equal compression can conceal opposite truth-retention status.
theorem compression_not_truth :
    ∃ C D : Finset ℕ,
      0 ∈ C ∧ 0 ∉ D ∧
      compression 2 (C.card : ℝ) = compression 2 (D.card : ℝ) := by
  refine ⟨{0}, {1}, ?_, ?_, ?_⟩
  · simp
  · simp
  · simp

-- 093: Lean totalizes logb at zero; therefore empty candidate
-- sets must be rejected before computing a meaningful score.
theorem empty_collision (N : ℝ) :
    compression N 0 = compression N 1 := by
  simp [compression]

end Groundminds.MR14

#print axioms Groundminds.MR14.compression_ratio
#print axioms Groundminds.MR14.compression_self
#print axioms Groundminds.MR14.compression_chain
#print axioms Groundminds.MR14.compression_mono
#print axioms Groundminds.MR14.compression_strict
#print axioms Groundminds.MR14.compression_bounds
#print axioms Groundminds.MR14.one_step_gain
#print axioms Groundminds.MR14.compression_equal_iff
#print axioms Groundminds.MR14.compression_not_truth
#print axioms Groundminds.MR14.empty_collision


-- MR15: RELATIVE ENTROPY AND CONDITIONAL BALANCE
-- All KL statements use positive probabilities on the indexed support.
-- For normalized KL both vectors sum to one; for conditioning q is
-- restricted to the support of p and may sum to less than one.
namespace Groundminds.MR15

open scoped BigOperators

noncomputable def klTerm (p q : ℝ) : ℝ := p * Real.log (p/q)

noncomputable def klNats {n : ℕ} (p q : Fin n → ℝ) : ℝ :=
  ∑ i : Fin n, klTerm (p i) (q i)

noncomputable def kl10 {n : ℕ} (p q : Fin n → ℝ) : ℝ :=
  klNats p q / Real.log 10

noncomputable def residual {n : ℕ} (N m : ℝ) (p q : Fin n → ℝ) : ℝ :=
  Groundminds.MR14.compression N m - kl10 p q

-- 094: Pointwise logarithmic inequality underlying Gibbs' inequality.
theorem term_lower (p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    p-q ≤ klTerm p q := by
  have h := Real.log_le_sub_one_of_pos (div_pos hq hp)
  have hm := mul_le_mul_of_nonneg_left h (le_of_lt hp)
  have he : p*(q/p-1) = q-p := by
    field_simp [ne_of_gt hp]
  rw [he, Real.log_div (ne_of_gt hq) (ne_of_gt hp)] at hm
  unfold klTerm
  rw [Real.log_div (ne_of_gt hp) (ne_of_gt hq)]
  nlinarith only [hm]

-- 095: Strictness whenever the two positive weights differ.
theorem term_strict (p q : ℝ) (hp : 0 < p) (hq : 0 < q)
    (hne : p ≠ q) : p-q < klTerm p q := by
  have hr : q/p ≠ 1 := by
    intro h
    have he := (div_eq_iff (ne_of_gt hp)).mp h
    apply hne
    linarith
  have h := Real.log_lt_sub_one_of_pos (div_pos hq hp) hr
  have hm := mul_lt_mul_of_pos_left h hp
  have he : p*(q/p-1) = q-p := by
    field_simp [ne_of_gt hp]
  rw [he, Real.log_div (ne_of_gt hq) (ne_of_gt hp)] at hm
  unfold klTerm
  rw [Real.log_div (ne_of_gt hp) (ne_of_gt hq)]
  nlinarith only [hm]

-- 096: Self-divergence vanishes on positive support.
theorem kl_self {n : ℕ} (p : Fin n → ℝ) (hp : ∀ i, 0 < p i) :
    klNats p p = 0 := by
  unfold klNats klTerm
  apply Finset.sum_eq_zero
  intro i _
  simp [div_self (ne_of_gt (hp i))]

-- 097: Normalization cancels the linear part exactly.
theorem gap_sum {n : ℕ} (p q : Fin n → ℝ)
    (hp : (∑ i : Fin n, p i) = 1)
    (hq : (∑ i : Fin n, q i) = 1) :
    (∑ i : Fin n, (klTerm (p i) (q i) - (p i-q i))) = klNats p q := by
  unfold klNats
  simp only [Finset.sum_sub_distrib, hp, hq, sub_self, sub_zero]

-- 098: Gibbs inequality for strictly positive finite distributions.
theorem kl_nonneg {n : ℕ} (p q : Fin n → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hqs : (∑ i : Fin n, q i) = 1) : 0 ≤ klNats p q := by
  rw [← gap_sum p q hps hqs]
  apply Finset.sum_nonneg
  intro i _
  exact sub_nonneg.mpr (term_lower (p i) (q i) (hp i) (hq i))

-- 099: Zero KL is equivalent to equality of the normalized distributions.
theorem kl_zero_iff {n : ℕ} (p q : Fin n → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hqs : (∑ i : Fin n, q i) = 1) : klNats p q = 0 ↔ p = q := by
  constructor
  · intro hz
    have hsum : (∑ i : Fin n, (klTerm (p i) (q i) - (p i-q i))) = 0 :=
      (gap_sum p q hps hqs).trans hz
    have hn : ∀ i ∈ (Finset.univ : Finset (Fin n)),
        0 ≤ klTerm (p i) (q i) - (p i-q i) := by
      intro i _
      exact sub_nonneg.mpr (term_lower (p i) (q i) (hp i) (hq i))
    have hzero := (Finset.sum_eq_zero_iff_of_nonneg hn).mp hsum
    funext i
    by_contra hne
    have hs := term_strict (p i) (q i) (hp i) (hq i) hne
    have hi := hzero i (Finset.mem_univ i)
    linarith only [hs, hi]
  · intro h
    subst q
    exact kl_self p hp

-- 100: Base-ten conversion preserves nonnegativity.
theorem kl10_nonneg {n : ℕ} (p q : Fin n → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hqs : (∑ i : Fin n, q i) = 1) : 0 ≤ kl10 p q := by
  unfold kl10
  exact div_nonneg (kl_nonneg p q hp hq hps hqs)
    (le_of_lt (Real.log_pos (by norm_num : (1 : ℝ) < 10)))

-- 101: Base-ten KL has exactly the same equality condition.
theorem kl10_zero_iff {n : ℕ} (p q : Fin n → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hqs : (∑ i : Fin n, q i) = 1) : kl10 p q = 0 ↔ p = q := by
  have hlog : Real.log (10 : ℝ) ≠ 0 := ne_of_gt (Real.log_pos (by norm_num))
  unfold kl10
  constructor
  · intro hz
    have hz' := (div_eq_iff hlog).mp hz
    have hzero : klNats p q = 0 := by simpa using hz'
    exact (kl_zero_iff p q hp hq hps hqs).mp hzero
  · intro h
    rw [(kl_zero_iff p q hp hq hps hqs).mpr h, zero_div]

-- 102: Conditioning on an event of prior probability s gives
-- KL(posterior || prior) = log10(1/s), even for nonuniform weights.
-- The index set is the retained support, not the whole original universe.
theorem conditional_kl {n : ℕ} (p q : Fin n → ℝ) (s : ℝ)
    (hs : 0 < s) (hp : ∀ i, 0 < p i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hcond : ∀ i, q i = s*p i) :
    kl10 p q = Groundminds.MR14.compression 1 s := by
  have hn : klNats p q = Real.log (1/s) := by
    unfold klNats
    calc
      (∑ i : Fin n, klTerm (p i) (q i)) =
          ∑ i : Fin n, p i * Real.log (1/s) := by
        apply Finset.sum_congr rfl
        intro i _
        unfold klTerm
        rw [hcond i]
        have hr : p i / (s*p i) = 1/s := by
          field_simp [ne_of_gt hs, ne_of_gt (hp i)]
        rw [hr]
      _ = Real.log (1/s) := by
        rw [← Finset.sum_mul, hps, one_mul]
  calc
    kl10 p q = Real.log (1/s) / Real.log 10 := by
      unfold kl10
      rw [hn]
    _ = Real.logb 10 (1/s) := Real.log_div_log
    _ = Groundminds.MR14.compression 1 s :=
      (Groundminds.MR14.compression_ratio 1 s (by norm_num) hs).symm

-- 103: Exact condition for cardinality compression to equal KL
-- in the conditioning model: the retained prior mass must be m/N.
theorem conditional_balance_iff {n : ℕ} (p q : Fin n → ℝ)
    (N m s : ℝ) (hN : 0 < N) (hm : 0 < m) (hs : 0 < s)
    (hp : ∀ i, 0 < p i) (hps : (∑ i : Fin n, p i) = 1)
    (hcond : ∀ i, q i = s*p i) :
    residual N m p q = 0 ↔ s = m/N := by
  have hc : Groundminds.MR14.compression N m =
      Groundminds.MR14.compression 1 (m/N) := by
    unfold Groundminds.MR14.compression
    rw [Real.logb_one, Real.logb_div (ne_of_gt hm) (ne_of_gt hN)]
    ring
  unfold residual
  rw [conditional_kl p q s hs hp hps hcond, hc, sub_eq_zero]
  rw [Groundminds.MR14.compression_equal_iff 1 (m/N) s (div_pos hm hN) hs]
  exact eq_comm

-- 104: C-H can be positive: matched distributions do not force C=0.
theorem residual_positive {n : ℕ} (p : Fin n → ℝ) (N m : ℝ)
    (hp : ∀ i, 0 < p i) (hm : 0 < m) (hNm : m < N) :
    0 < residual N m p p := by
  have hc := Groundminds.MR14.compression_strict N N m hm hNm
  rw [Groundminds.MR14.compression_self] at hc
  unfold residual kl10
  rw [kl_self p hp, zero_div, sub_zero]
  exact hc

-- 105: C-H can be negative: no cardinality reduction, but unequal
-- normalized distributions have strictly positive relative entropy.
theorem residual_negative {n : ℕ} (p q : Fin n → ℝ) (N : ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hqs : (∑ i : Fin n, q i) = 1) (hne : p ≠ q) :
    residual N N p q < 0 := by
  have hn := kl10_nonneg p q hp hq hps hqs
  have hne0 : kl10 p q ≠ 0 := by
    intro hz
    exact hne ((kl10_zero_iff p q hp hq hps hqs).mp hz)
  have hpos : 0 < kl10 p q := lt_of_le_of_ne hn (Ne.symm hne0)
  unfold residual
  rw [Groundminds.MR14.compression_self]
  linarith only [hpos]

end Groundminds.MR15

#print axioms Groundminds.MR15.term_lower
#print axioms Groundminds.MR15.term_strict
#print axioms Groundminds.MR15.kl_self
#print axioms Groundminds.MR15.gap_sum
#print axioms Groundminds.MR15.kl_nonneg
#print axioms Groundminds.MR15.kl_zero_iff
#print axioms Groundminds.MR15.kl10_nonneg
#print axioms Groundminds.MR15.kl10_zero_iff
#print axioms Groundminds.MR15.conditional_kl
#print axioms Groundminds.MR15.conditional_balance_iff
#print axioms Groundminds.MR15.residual_positive
#print axioms Groundminds.MR15.residual_negative


-- MR16: DISCRETE RESIDUAL DYNAMICS AND CONDITIONAL STABILITY
namespace Groundminds.MR16

noncomputable def score (N m s : ℝ) : ℝ :=
  Groundminds.MR14.compression N m - Groundminds.MR14.compression 1 s

-- 106: Connect the scalar score to the previously defined KL residual.
theorem score_from_conditioning {n : ℕ} (p q : Fin n → ℝ)
    (N m s : ℝ) (hs : 0 < s) (hp : ∀ i, 0 < p i)
    (hps : (∑ i : Fin n, p i) = 1)
    (hcond : ∀ i, q i = s*p i) :
    Groundminds.MR15.residual N m p q = score N m s := by
  unfold Groundminds.MR15.residual score
  rw [Groundminds.MR15.conditional_kl p q s hs hp hps hcond]

-- 107: Exact log-ratio representation (positive counts and mass).
theorem score_ratio (N m s : ℝ)
    (hN : 0 < N) (hm : 0 < m) (hs : 0 < s) :
    score N m s = Real.logb 10 (s/(m/N)) := by
  unfold score Groundminds.MR14.compression
  rw [Real.logb_one,
    Real.logb_div (ne_of_gt hs) (ne_of_gt (div_pos hm hN)),
    Real.logb_div (ne_of_gt hm) (ne_of_gt hN)]
  ring

-- 108: Exact increment; no assumption of equilibrium or attraction.
theorem score_step (N m k s t : ℝ) :
    score N k t - score N m s =
    Groundminds.MR14.compression m k -
    Groundminds.MR14.compression s t := by
  unfold score Groundminds.MR14.compression
  ring

-- 109: The increment is the log ratio of the two retention fractions.
theorem step_ratio (N m k s t : ℝ)
    (hm : 0 < m) (hk : 0 < k) (hs : 0 < s) (ht : 0 < t) :
    score N k t - score N m s = Real.logb 10 ((t/s)/(k/m)) := by
  rw [score_step,
    Groundminds.MR14.compression_ratio m k hm hk,
    Groundminds.MR14.compression_ratio s t hs ht]
  rw [Real.logb_div (ne_of_gt (div_pos ht hs)) (ne_of_gt (div_pos hk hm)),
    Real.logb_div (ne_of_gt hm) (ne_of_gt hk),
    Real.logb_div (ne_of_gt hs) (ne_of_gt ht),
    Real.logb_div (ne_of_gt ht) (ne_of_gt hs),
    Real.logb_div (ne_of_gt hk) (ne_of_gt hm)]
  ring

-- 110: Exact sign criterion for the change in score.
theorem step_positive_iff (N m k s t : ℝ)
    (hm : 0 < m) (hk : 0 < k) (hs : 0 < s) (ht : 0 < t) :
    score N m s < score N k t ↔ k/m < t/s := by
  have hstep := step_ratio N m k s t hm hk hs ht
  rw [Real.logb_div (ne_of_gt (div_pos ht hs))
    (ne_of_gt (div_pos hk hm))] at hstep
  constructor
  · intro h
    by_contra hn
    have hle : t/s ≤ k/m := le_of_not_gt hn
    have hl := Real.logb_le_logb_of_le (b := 10)
      (by norm_num) (div_pos ht hs) hle
    linarith only [h, hstep, hl]
  · intro h
    have hl := Real.logb_lt_logb (b := 10)
      (by norm_num) (div_pos hk hm) h
    linarith only [hstep, hl]

-- 111: Balance preservation is equal relative retention, not mere nesting.
theorem step_unchanged_iff (N m k s t : ℝ)
    (hm : 0 < m) (hk : 0 < k) (hs : 0 < s) (ht : 0 < t) :
    score N m s = score N k t ↔ k/m = t/s := by
  have hstep := step_ratio N m k s t hm hk hs ht
  rw [Real.logb_div (ne_of_gt (div_pos ht hs))
    (ne_of_gt (div_pos hk hm))] at hstep
  constructor
  · intro h
    have hlog : Groundminds.MR14.compression 1 (k/m) =
        Groundminds.MR14.compression 1 (t/s) := by
      unfold Groundminds.MR14.compression
      linarith only [h, hstep]
    exact (Groundminds.MR14.compression_equal_iff 1 (k/m) (t/s)
      (div_pos hk hm) (div_pos ht hs)).mp hlog
  · intro h
    rw [h] at hstep
    linarith only [hstep]

-- 112: A balanced two-candidate subset can leave balance in either
-- direction when reduced to a singleton. The masses are feasible under
-- a four-element prior (2/5, 1/10, 1/4, 1/4).
theorem balanced_nesting_counterexample :
    score 4 2 (1/2) = 0 ∧
    0 < score 4 1 (2/5) ∧ score 4 1 (1/10) < 0 := by
  have hz : score 4 2 (1/2) = 0 := by
    rw [score_ratio 4 2 (1/2) (by norm_num) (by norm_num) (by norm_num)]
    norm_num [Real.logb_one]
  have hp := (step_positive_iff 4 2 1 (1/2) (2/5)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)).mpr (by norm_num)
  have hn : score 4 1 (1/10) < score 4 2 (1/2) := by
    apply (step_positive_iff 4 1 2 (1/10) (1/2)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)).mpr
    norm_num
  exact ⟨hz, by linarith only [hp, hz], by linarith only [hn, hz]⟩

-- 113: An imposed linear feedback law is a strict contraction exactly
-- when the magnitude of its multiplier is less than one.
theorem contraction_iff (a : ℝ) :
    (∀ r : ℝ, r ≠ 0 → |a*r| < |r|) ↔ |a| < 1 := by
  constructor
  · intro h
    simpa using h 1 (by norm_num)
  · intro h r hr
    have hp : 0 < |r| := abs_pos.mpr hr
    rw [abs_mul]
    simpa only [one_mul] using mul_lt_mul_of_pos_right h hp

-- 114: Exact finite-time dynamics under the assumed feedback law.
theorem feedback_exact (a : ℝ) (x : ℕ → ℝ)
    (hstep : ∀ t, x (t+1) = a*x t) (t : ℕ) :
    x t = a^t*x 0 := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [hstep t, ih, pow_succ]
    ring

-- 115: Exact absolute error after any finite number of feedback steps.
theorem feedback_error (a : ℝ) (x : ℕ → ℝ)
    (hstep : ∀ t, x (t+1) = a*x t) (t : ℕ) :
    |x t| = |a^t| * |x 0| := by
  rw [feedback_exact a x hstep t, abs_mul]

-- 116: A one-step robustness certificate under bounded disturbance.
theorem robust_step (a r w R e : ℝ)
    (hr : |r| ≤ R) (hw : |w| ≤ e)
    (hbudget : |a| * R+e ≤ R) : |a*r+w| ≤ R := by
  have hm : |a*r| ≤ |a| * R := by
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left hr (abs_nonneg a)
  have hm' := abs_le.mp hm
  have hw' := abs_le.mp hw
  apply abs_le.mpr
  constructor <;> linarith only [hm'.1, hm'.2, hw'.1, hw'.2, hbudget]

-- 117: Every future step stays in the certified interval, provided
-- the same feedback and disturbance bounds remain valid.
theorem robust_invariant (a R e : ℝ) (x w : ℕ → ℝ)
    (hinit : |x 0| ≤ R)
    (hstep : ∀ t, x (t+1) = a*x t+w t)
    (hnoise : ∀ t, |w t| ≤ e)
    (hbudget : |a| * R+e ≤ R) (t : ℕ) : |x t| ≤ R := by
  induction t with
  | zero => exact hinit
  | succ t ih =>
    rw [hstep t]
    exact robust_step a (x t) (w t) R e ih (hnoise t) hbudget

end Groundminds.MR16

#print axioms Groundminds.MR16.score_from_conditioning
#print axioms Groundminds.MR16.score_ratio
#print axioms Groundminds.MR16.score_step
#print axioms Groundminds.MR16.step_ratio
#print axioms Groundminds.MR16.step_positive_iff
#print axioms Groundminds.MR16.step_unchanged_iff
#print axioms Groundminds.MR16.balanced_nesting_counterexample
#print axioms Groundminds.MR16.contraction_iff
#print axioms Groundminds.MR16.feedback_exact
#print axioms Groundminds.MR16.feedback_error
#print axioms Groundminds.MR16.robust_step
#print axioms Groundminds.MR16.robust_invariant



-- Article-level statement: new composition of existing V041 lemmas.
namespace Groundminds.Article
open scoped BigOperators

theorem conditional_residual_formula {n : ℕ} (p q : Fin n → ℝ)
    (N m s : ℝ) (hN : 0 < N) (hm : 0 < m) (hs : 0 < s)
    (hp : ∀ i, 0 < p i) (hps : (∑ i : Fin n, p i) = 1)
    (hcond : ∀ i, q i = s*p i) :
    Groundminds.MR15.residual N m p q = Real.logb 10 (s/(m/N)) := by
  exact (Groundminds.MR16.score_from_conditioning p q N m s hs hp hps hcond).trans
    (Groundminds.MR16.score_ratio N m s hN hm hs)

end Groundminds.Article

#print axioms Groundminds.Article.conditional_residual_formula

-- V2: actual finite hypothesis space, subset and full posterior.
namespace Groundminds.FiniteBalance
open scoped BigOperators

noncomputable def mass {n : ℕ} (q : Fin n → ℝ)
    (S : Finset (Fin n)) : ℝ := ∑ i ∈ S, q i

noncomputable def posterior {n : ℕ} (q : Fin n → ℝ)
    (S : Finset (Fin n)) (i : Fin n) : ℝ :=
  if i ∈ S then q i / mass q S else 0

noncomputable def C {n : ℕ} (S : Finset (Fin n)) : ℝ :=
  MR14.compression (n : ℝ) (S.card : ℝ)

noncomputable def H {n : ℕ} (q : Fin n → ℝ)
    (S : Finset (Fin n)) : ℝ := MR15.kl10 (posterior q S) q

noncomputable def psi {n : ℕ} (q : Fin n → ℝ)
    (S : Finset (Fin n)) : ℝ := C S - H q S

theorem mass_pos {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) : 0 < mass q S := by
  unfold mass
  exact Finset.sum_pos (fun i _ => hq i) hS

theorem mass_le_one {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hQ : (∑ i, q i) = 1) : mass q S ≤ 1 := by
  unfold mass
  rw [← hQ]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S)
    (fun i _ _ => (hq i).le)

theorem card_bounds {n : ℕ} (S : Finset (Fin n)) (hS : S.Nonempty) :
    0 < (S.card : ℝ) ∧ (S.card : ℝ) ≤ (n : ℝ) := by
  have hp : 0 < S.card := Finset.card_pos.mpr hS
  have hc : S.card ≤ n := by
    simpa using Finset.card_le_card (Finset.subset_univ S)
  exact ⟨by exact_mod_cast hp, by exact_mod_cast hc⟩

theorem posterior_on {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (i : Fin n) (hi : i ∈ S) : posterior q S i = q i / mass q S := by
  simp [posterior, hi]

theorem posterior_off {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (i : Fin n) (hi : i ∉ S) : posterior q S i = 0 := by
  simp [posterior, hi]

theorem posterior_nonneg {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) (i : Fin n) :
    0 ≤ posterior q S i := by
  by_cases hi : i ∈ S
  · rw [posterior_on q S i hi]
    exact div_nonneg (hq i).le (mass_pos q S hq hS).le
  · simp [posterior_off q S i hi]

theorem posterior_support {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) (i : Fin n) :
    0 < posterior q S i ↔ i ∈ S := by
  constructor
  · intro hp
    by_contra hi
    rw [posterior_off q S i hi] at hp
    exact (lt_irrefl 0) hp
  · intro hi
    rw [posterior_on q S i hi]
    exact div_pos (hq i) (mass_pos q S hq hS)

theorem posterior_sum_on {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) :
    (∑ i ∈ S, posterior q S i) = 1 := by
  calc
    (∑ i ∈ S, posterior q S i) = ∑ i ∈ S, q i / mass q S := by
      apply Finset.sum_congr rfl
      intro i hi
      exact posterior_on q S i hi
    _ = mass q S / mass q S := by unfold mass; rw [Finset.sum_div]
    _ = 1 := div_self (ne_of_gt (mass_pos q S hq hS))

theorem posterior_sum {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) :
    (∑ i, posterior q S i) = 1 := by
  have he : (∑ i ∈ S, posterior q S i) = ∑ i, posterior q S i := by
    apply Finset.sum_subset (Finset.subset_univ S)
    intro i _ hi
    exact posterior_off q S i hi
  rw [← he]
  exact posterior_sum_on q S hq hS

theorem kl_restrict {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n)) :
    MR15.klNats (posterior q S) q = ∑ i ∈ S, MR15.klTerm (posterior q S i) (q i) := by
  unfold MR15.klNats
  symm
  apply Finset.sum_subset (Finset.subset_univ S)
  intro i _ hi
  rw [posterior_off q S i hi]
  simp [MR15.klTerm]

theorem conditional_kl {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) :
    H q S = MR14.compression 1 (mass q S) := by
  have hs := mass_pos q S hq hS
  have hn : MR15.klNats (posterior q S) q = Real.log (1 / mass q S) := by
    rw [kl_restrict]
    calc
      (∑ i ∈ S, MR15.klTerm (posterior q S i) (q i)) =
          ∑ i ∈ S, posterior q S i * Real.log (1 / mass q S) := by
        apply Finset.sum_congr rfl
        intro i hi
        unfold MR15.klTerm
        have hr : posterior q S i / q i = 1 / mass q S := by
          rw [posterior_on q S i hi]
          field_simp [ne_of_gt hs, ne_of_gt (hq i)]
        rw [hr]
      _ = Real.log (1 / mass q S) := by
        rw [← Finset.sum_mul, posterior_sum_on q S hq hS, one_mul]
  calc
    H q S = Real.log (1 / mass q S) / Real.log 10 := by
      unfold H MR15.kl10
      rw [hn]
    _ = Real.logb 10 (1 / mass q S) := Real.log_div_log
    _ = MR14.compression 1 (mass q S) :=
      (MR14.compression_ratio 1 (mass q S) (by norm_num) hs).symm

theorem residual_score {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) :
    psi q S = MR16.score (n : ℝ) (S.card : ℝ) (mass q S) := by
  unfold psi C MR16.score
  rw [conditional_kl q S hq hS]

theorem residual_formula {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) :
    psi q S = Real.logb 10 (mass q S / ((S.card : ℝ) / (n : ℝ))) := by
  have hc := card_bounds S hS
  rw [residual_score q S hq hS]
  exact MR16.score_ratio _ _ _ (lt_of_lt_of_le hc.1 hc.2) hc.1 (mass_pos q S hq hS)

theorem balance_iff {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) :
    psi q S = 0 ↔ mass q S = (S.card : ℝ) / (n : ℝ) := by
  have hc := card_bounds S hS
  have hn := lt_of_lt_of_le hc.1 hc.2
  have hs := mass_pos q S hq hS
  have he : MR14.compression (n : ℝ) (S.card : ℝ) =
      MR14.compression 1 ((S.card : ℝ) / (n : ℝ)) := by
    unfold MR14.compression
    rw [Real.logb_one, Real.logb_div (ne_of_gt hc.1) (ne_of_gt hn)]
    ring
  rw [residual_score q S hq hS]
  unfold MR16.score
  rw [he, sub_eq_zero,
    MR14.compression_equal_iff 1 _ _ (div_pos hc.1 hn) hs]
  exact eq_comm

theorem uniform_balance {n : ℕ} (q : Fin n → ℝ) (S : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty)
    (hu : ∀ i, q i = 1 / (n : ℝ)) : psi q S = 0 := by
  apply (balance_iff q S hq hS).mpr
  unfold mass
  calc
    (∑ i ∈ S, q i) = ∑ _i ∈ S, (1 / (n : ℝ)) := by
      apply Finset.sum_congr rfl
      intro i _
      exact hu i
    _ = (S.card : ℝ) / (n : ℝ) := by simp [div_eq_mul_inv]

theorem singleton_balance_iff {n : ℕ} (q : Fin n → ℝ)
    (hq : ∀ i, 0 < q i) :
    (∀ i, psi q ({i} : Finset (Fin n)) = 0) ↔ (∀ i, q i = 1 / (n : ℝ)) := by
  constructor
  · intro h i
    have he := (balance_iff q ({i} : Finset (Fin n)) hq (by simp)).mp (h i)
    simpa [mass] using he
  · intro h i
    exact uniform_balance q {i} hq (by simp) h

theorem residual_change {n : ℕ} (q : Fin n → ℝ) (S T : Finset (Fin n))
    (hq : ∀ i, 0 < q i) (hS : S.Nonempty) (hT : T.Nonempty) :
    psi q T - psi q S = Real.logb 10
      ((mass q T / mass q S) / ((T.card : ℝ) / (S.card : ℝ))) := by
  rw [residual_score q T hq hT, residual_score q S hq hS]
  exact MR16.step_ratio _ _ _ _ _ (card_bounds S hS).1 (card_bounds T hT).1
    (mass_pos q S hq hS) (mass_pos q T hq hT)

-- The paper-facing certificate includes probability and cardinality bounds,
-- posterior normalization, full-space KL identity and exact balance.
theorem finite_balance_certificate {n : ℕ} (q : Fin n → ℝ)
    (S : Finset (Fin n)) (hq : ∀ i, 0 < q i)
    (hQ : (∑ i, q i) = 1) (hS : S.Nonempty) :
    (0 < mass q S ∧ mass q S ≤ 1) ∧
    (0 < (S.card : ℝ) ∧ (S.card : ℝ) ≤ (n : ℝ)) ∧
    (∀ i, 0 ≤ posterior q S i) ∧
    (∑ i, posterior q S i) = 1 ∧
    H q S = MR14.compression 1 (mass q S) ∧
    psi q S = Real.logb 10 (mass q S / ((S.card : ℝ) / (n : ℝ))) ∧
    (psi q S = 0 ↔ mass q S = (S.card : ℝ) / (n : ℝ)) := by
  exact ⟨⟨mass_pos q S hq hS, mass_le_one q S hq hQ⟩,
    card_bounds S hS, posterior_nonneg q S hq hS, posterior_sum q S hq hS,
    conditional_kl q S hq hS, residual_formula q S hq hS, balance_iff q S hq hS⟩

end Groundminds.FiniteBalance

#print axioms Groundminds.FiniteBalance.mass_pos
#print axioms Groundminds.FiniteBalance.mass_le_one
#print axioms Groundminds.FiniteBalance.card_bounds
#print axioms Groundminds.FiniteBalance.posterior_on
#print axioms Groundminds.FiniteBalance.posterior_off
#print axioms Groundminds.FiniteBalance.posterior_nonneg
#print axioms Groundminds.FiniteBalance.posterior_support
#print axioms Groundminds.FiniteBalance.posterior_sum_on
#print axioms Groundminds.FiniteBalance.posterior_sum
#print axioms Groundminds.FiniteBalance.kl_restrict
#print axioms Groundminds.FiniteBalance.conditional_kl
#print axioms Groundminds.FiniteBalance.residual_score
#print axioms Groundminds.FiniteBalance.residual_formula
#print axioms Groundminds.FiniteBalance.balance_iff
#print axioms Groundminds.FiniteBalance.uniform_balance
#print axioms Groundminds.FiniteBalance.singleton_balance_iff
#print axioms Groundminds.FiniteBalance.residual_change
#print axioms Groundminds.FiniteBalance.finite_balance_certificate
