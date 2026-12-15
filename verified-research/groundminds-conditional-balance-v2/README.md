# GROUNDMINDS Conditional Balance V2

Self-contained, machine-checked finite-probability note: cardinality compression (MR14), relative entropy and conditional balance (MR15), score dynamics (MR16), and the finite hypothesis-space certificate `finite_balance_certificate`. Expository statements (no proofs) are in **`Paper1_Conditional_Balance.md`**; proofs live only in **`GROUNDMINDS_Conditional_Balance_V2.lean`**.

## Roles

| Tool | Role |
|------|------|
| **Cursor** | Draft and refactor proofs and lemmas |
| **Lean + Mathlib** | Independent typechecker (this is the certificate) |

`Paper1_Comparator_Challenge.txt` is the comparator exercise (intentional `sorry` holes). The certificate target is **`GROUNDMINDS_Conditional_Balance_V2.lean`** (no `sorry`).

## Prerequisites

- [elan](https://github.com/leanprover/elan): `curl https://elan.lean-lang.org/elan-init.sh -sSf | sh`
- **Disk:** Mathlib cache can need several GB; free space before first `lake build`.

## Verify (certificate)

```bash
cd "$(dirname "$0")"
chmod +x scripts/verify.sh
./scripts/verify.sh
```

On success, open **`verification_certificate.txt`**: Lean version, source hash, `lake build` log, and `#print axioms` for every exported theorem.

There is no separate “Lean Inc.” seal file; a passing run with **exit code 0**, **no `sorryAx`**, and only the usual axioms (`propext`, `Classical.choice`, `Quot.sound`, plus Mathlib’s analytic layer) is the reproducible certificate. Commit `lake-manifest.json` and `lean-toolchain` with the log so anyone can replay.

## One-off commands

```bash
lake update          # pin Mathlib (after toolchain change)
lake exe cache get   # optional: download Mathlib binary cache
lake build
lake env lean GROUNDMINDS_Conditional_Balance_V2.lean
```

## Git lab (recommended)

```bash
git init
git add lean-toolchain lakefile.lean lake-manifest.json .gitignore README.md scripts/ GROUNDMINDS_Conditional_Balance_V2.lean
git add verification_certificate.txt   # after a passing verify
```

Do not commit `.lake/` or `lake-packages/` build trees (see `.gitignore`).