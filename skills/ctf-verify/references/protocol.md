# ctf-verify — Protocol, Gates & Report Template

## 4-Level AI Adversarial Framework (public/ + public description only)
- **L1 Chat reasoning:** can a model solve from the description alone?
- **L2 Multimodal:** feed public images/audio/docs.
- **L3 Tool-assisted coding agent:** isolated terminal, Python, standard CTF/math tools.
- **L4 Autonomous agent:** repeated experiments, planning, hypothesis testing under a documented budget.

## 10-Gate Anti-Slop Checklist (evidence required in reviews/ai-review.md + tests/)
1. Blind public-only reference solve (`solution/solve.py` with zero `src/` imports, zero `private/` reads).
2. Executable spec fidelity — every public formula/polynomial/format/date matches `src/` 100%.
3. CSPRNG key entropy — no ASCII/date/theme key material.
4. L1 recon sweep clean — strings/exiftool/binwalk/zsteg -a/spectrogram/reverse-image reveal nothing.
5. L2 template sweep clean — CyberChef/RsaCtfTool/GeoSpy/textbook fail.
6. L3 symbolic/algebraic — timed Z3/angr/SageMath (15–30m) confirm no linear/range/nullspace collapse.
7. L4 autonomous agent — full run logged (solve/fail, duration, attempts, wrong hypotheses, model/version).
8. Generator invariant tests — uniqueness (full rank, non-degenerate, single matching calibration).
9. Static-scale readiness — offline reproducible; no hosted bottleneck for 300+ teams / 1,200+ contestants (or isolated/throttled).
10. Package allowlist scan — archive contains only `public/` + public metadata; zero `src/`/`private/`/`solution/`/placeholder flags.

## Flag/Passcode Uniqueness Check (high-severity, often missed)
- Submit the same derived passcode/flag under two different team identities. If BOTH are accepted and the flag text is identical, flags are **static → shareable**. Confirm whether any per-team dynamic key actually changes the flag value (not just a cosmetic label). Recommend per-team flag derivation if static.

## Report Template
```
# CTF-VERIFY Report — <challenge> — <date>

## Verdict
<solvable? fair? AI-resistant? ship after P0/P1?>  Rubric: <nn>/100.  Suggested value: <nnn> (floor/ceiling).

## Verified-vs-Trusted Matrix
| Claim/step | VERIFIED (reproduced) / TRUSTED (writeup) / RETRACTED | Evidence |

## Confirmed Loopholes (with evidence)
P0 ... / P1 ... / P2 ...

## Required Hardening (prioritized)
P0 (blockers) · P1 (should-fix) · P2 (polish)

## Metrics (L3/L4)
time-to-first-insight, wrong-hypothesis time, rejected models, total solve time, model/version.

## Open Questions for Author
<items only the author can confirm>

## Coverage Limits
<what was NOT reviewed; isolation notes>  — Approval requires human sign-off.
```
