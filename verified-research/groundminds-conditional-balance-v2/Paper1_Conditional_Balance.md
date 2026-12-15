# Conditional Balance on Finite Hypothesis Classes

**GROUNDMINDS verified release (Lean 4 / Mathlib)**  
**Audience:** readers comfortable with finite probability and elementary information theory.  
This note is self-contained. Proofs are machine-checked in `GROUNDMINDS_Conditional_Balance_V2.lean`; what follows is notation and theorem statements only.

## 1. Cardinality compression (base ten)

For positive counts \(N,m\), define **compression**
\[
C(N,m)=\log_{10} N-\log_{10} m=\log_{10}(N/m).
\]
The formal development (`Groundminds.MR14`) proves:

- **Ratio, chain, and reflexivity:** \(C(N,N)=0\); \(C(N,m)+C(m,k)=C(N,k)\); agreement with \(\log_{10}(N/m)\).
- **Monotonicity:** if \(0<k\le m\) then \(C(N,m)\le C(N,k)\), with strict inequality when \(k<m\).
- **Bounds:** for \(1\le m\le N\), \(0\le C(N,m)\le \log_{10} N\).
- **One-step gain:** removing at least one candidate lowers compression by at least \(\log_{10}(m/(m-1))\) when \(k+1\le m\).
- **Injectivity on counts:** for \(m,k>0\), \(C(N,m)=C(N,k)\iff m=k\) (as reals encoding positive integers).
- **Truth vs. cardinality:** equal compression need not align truth retention (`compression_not_truth`); empty sets collide under \(\log_{10}\) conventions (`empty_collision`).

## 2. Relative entropy and conditional balance

On a finite support `Fin n`, with positive weights \(p_i,q_i\), define pointwise terms and (natural-unit) KL
\[
D_{\mathrm{kl}}(p_i\|q_i)=p_i\log(p_i/q_i),\qquad \mathrm{KL}_\mathrm{nats}(p,q)=\sum_i D_{\mathrm{kl}}(p_i\|q_i),
\]
and base-ten divergence \(\mathrm{KL}_{10}=\mathrm{KL}_\mathrm{nats}/\log 10\).

Under normalization \(\sum p_i=\sum q_i=1\) and pointwise positivity, Gibbs inequality yields \(\mathrm{KL}_\mathrm{nats}(p,q)\ge 0\) with equality iff \(p=q\) (`kl_nonneg`, `kl_zero_iff`; base-ten analogues `kl10_nonneg`, `kl10_zero_iff`).

**Conditioning model.** If \(q_i=s\,p_i\) for fixed \(s>0\) and \(\sum p_i=1\), then
\[
\mathrm{KL}_{10}(p,q)=\log_{10}(1/s)=C(1,s).
\]
**Residual** \(R(N,m,p,q)=C(N,m)-\mathrm{KL}_{10}(p,q)\) vanishes iff \(s=m/N\) (`conditional_balance_iff`).

**Signed residuals.** Matching normalized laws can yield \(R>0\) when \(m<N\) (`residual_positive`); unequal laws on full support can yield \(R<0\) (`residual_negative`).

## 3. Scalar score and discrete dynamics

Define the **score**
\[
S(N,m,s)=C(N,m)-C(1,s)=\log_{10}\!\big(s/(m/N)\big)
\]
for positive \(N,m,s\) (`score_ratio`). Step laws compare retention fractions (`step_ratio`, `step_positive_iff`, `step_unchanged_iff`). A explicit finite counterexample shows balanced two-candidate nesting need not preserve balance under refinement (`balanced_nesting_counterexample`). Linear feedback \(x_{t+1}=a x_t\) has contraction iff \(|a|<1\) (`contraction_iff`), with exact trajectories and robustness certificates (`feedback_exact`, `robust_invariant`).

## 4. Finite hypothesis spaces

Fix \(n\in\mathbb{N}\), full law \(q: \mathrm{Fin}\,n\to\mathbb{R}_{>0}\) with \(\sum_i q_i=1\), and a nonempty subset \(S\subseteq \mathrm{Fin}\,n\).

- **Mass** \(m(S)=\sum_{i\in S} q_i\in(0,1]\).
- **Posterior on \(S\)** renormalizes \(q\) on \(S\) and assigns zero off \(S\); \(\sum_i \pi_i=1\).
- **Compression** \(C(S)=\log_{10}(n/|S|)\); **divergence** \(H(S)=\mathrm{KL}_{10}(\pi,q)\).
- **Psi residual** \(\psi(S)=C(S)-H(S)=\log_{10}\big(m(S)/(|S|/n)\big)\).

**Balance.** \(\psi(S)=0\) iff \(m(S)=|S|/n\) (`balance_iff`). Uniform full-space law balances every nonempty \(S\) (`uniform_balance`).

**Certificate.** Theorem `finite_balance_certificate` packages mass bounds, cardinality bounds, posterior normalization, the conditioning identity \(H(S)=C(1,m(S))\), the closed form for \(\psi(S)\), and the balance equivalence.

## 5. Comparator exercise

`Paper1_Comparator_Challenge.txt` lists the same statements with intentional `sorry` holes for independent proof replay. The verified artifact is the `.lean` file only.

## 6. Verification

Pin `lean-toolchain`, `lake-manifest.json`, run `scripts/verify.sh`, and inspect `verification_certificate.txt` for `RESULT: PASS`, source SHA-256, and `#print axioms` output (no `sorryAx`).