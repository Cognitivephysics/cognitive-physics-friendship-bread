# Verified research (Lean)

Machine-checked mathematics released alongside Friendship Bread. Each subdirectory is a pinned Lake project with `RELEASE_MANIFEST.json`, `verification_certificate.txt`, and tag **`v1.0.0-verified`** on the upstream project.

| Project | Tag | Lean proofs |
|---------|-----|-------------|
| [groundminds-conditional-balance-v2](groundminds-conditional-balance-v2/) | `v1.0.0-verified` | Finite cardinality compression, conditional KL balance, `finite_balance_certificate` |

Replay: `cd groundminds-conditional-balance-v2 && ./scripts/verify.sh` (requires elan + Mathlib cache).