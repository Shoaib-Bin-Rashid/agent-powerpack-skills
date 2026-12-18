---
name: ctf-verify
description: Adversarial CTF challenge verification skill. Read-only auditor that attempts to solve a finished challenge from public/ materials ONLY across the 4-level AI adversarial framework, runs the mandatory 10-gate anti-slop checklist and shortcut-leak audit, scores the 100-point quality rubric, hunts loopholes (static/shareable flags, src leaks, range/linear/kernel collapses, accidental flag exposure), and emits a verified-vs-trusted audit report. Never approves a release.
---

# ctf-verify: Blind Adversarial Challenge Audit

`/ctf-verify` is the release gate counterpart to `ctf-author`. It independently tries to break and solve a challenge using ONLY contestant-facing materials, scores it, and reports every loophole and required hardening item. It is strictly read-only on the challenge and never grants approval.

Reference guide: [protocol.md](references/protocol.md) — 4-level framework, 10-gate checklist, metrics, and the report template.

---

## 1. Core Invariants

1. **Strict Read-Only:** Never modify the challenge (`public/`, `src/`, `private/`, `solution/`, generator, or docs). Write findings ONLY to a separate report location (e.g. `reviews/ai-review.md` or `audit-reports/CTF-VERIFY-[date].md`).
2. **Public-Only Blind Solve:** All solve attempts run in an isolated directory containing ONLY a copy of `public/` plus public OSINT. Zero imports from `src/`, zero reads from `private/`/`solution/`. If the audit needs `src/` to understand something, that fact is itself a finding (spec/public gap).
3. **No False Claims:** Every conclusion is labeled **VERIFIED** (reproduced/executed in this audit) or **TRUSTED** (relied on author writeup/values without re-derivation). Disclose coverage limits, unreviewed areas, and uncertainties. Retract and correct any earlier claim proven wrong.
4. **Product Owner Gate:** A passing audit is NOT approval. Releases require explicit written human sign-off.
5. **Language Policy:** English/Latin only; zero Bengali Unicode in reports.
6. **Isolation for Untrusted Content:** Evaluate any contestant-agent/untrusted-content behavior only in an isolated environment; never execute challenge-supplied payloads against the host.

## 2. Audit Pipeline

1. **Inventory & Separation Scan** — list `public/` vs non-public; confirm the release archive would contain ONLY `public/` (allowlist scan). Flag any `src/`/`private/`/`solution/`/placeholder-flag leak.
2. **Level 1 Recon Sweep** — `strings`, `exiftool`, `binwalk`, `zsteg -a`, spectrogram view, reverse image search. Must reveal zero flags/shortcuts.
3. **Level 2 Template Sweep** — CyberChef, RsaCtfTool, GeoSpy, textbook scripts must fail.
4. **Level 3 Symbolic/Algebraic** — timed Z3 / angr / SageMath (15–30 min budget); confirm no linear, range, or nullspace collapse.
5. **Level 4 Autonomous Solve** — full tool-using blind solve on `public/` only; log solve/fail, duration, attempts, wrong hypotheses, model/version.
6. **Shortcut-Leak Audit** — ASCII/date/theme keys, range leaks, `y=ax+b` calibration, trivial left-kernel/eigenvalue collapse, small CRT, and (critically) **flag/passcode uniqueness** (static → shareable across teams).
7. **Generator Invariant Check** — uniqueness (full rank / single matching calibration / non-degenerate instance) using `tests/` where provided.
8. **Rubric Scoring & Point Recommendation** — 100-pt rubric; 0–1000 dynamic-decay value (depth 30 / breadth 20 / AI-resistance 25 / human-gate 15 / scarcity 10).
9. **Report** — emit the verified-vs-trusted report (see protocol.md), prioritized P0/P1/P2 hardening, and open questions only the author can answer.

## 3. Mandatory 10-Gate Pass (all must pass with evidence)

Blind public-only reference solve · executable spec fidelity (public == src) · CSPRNG key entropy · Level 1 recon clean · Level 2 template clean · Level 3 symbolic/algebraic no-collapse · Level 4 autonomous agent logged · generator uniqueness tests · static-scale readiness (300+ teams / 1,200+ contestants, no hosted bottleneck) · package allowlist scan. See protocol.md.

## 4. Metrics to record (per Level 3/4 run)

Solve success/fail · total verified solve time · time to first insight · time on wrong hypotheses · rejected models · attempts · tool usage · human interventions · compute cost · intended vs unintended path · shortcut vulns · accidental flag exposure · reproducibility · model/version · date. Targets: Hard ≥ 30 min, Insane ≥ 60 min autonomous.

## 5. Output

A single audit report containing: VERIFIED-vs-TRUSTED matrix, confirmed loopholes with evidence, retractions of any earlier wrong claim, prioritized hardening (P0/P1/P2), rubric score + point recommendation, and explicit open questions for the author. End with a status line and the statement that approval requires human sign-off — never approve.
