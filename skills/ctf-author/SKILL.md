---
name: ctf-author
description: CTF problem-setter skill. Designs and scaffolds original, fair, measurably AI-resistant CTF challenges (crypto, rev, pwn, web, forensics, stego, OSINT, misc) end to end — enforcing a 10-stage authoring workflow, the 6 unslop principles, the category-by-category anti-slop arsenal, strict public/private separation, and a mandatory hand-off to ctf-verify before any approval.
---

# ctf-author: Original & AI-Resistant CTF Problem Setter

`/ctf-author` turns a concept into a release-ready CTF challenge that is original, fair, human-solvable, and measurably resistant to multimodal AI, reasoning models, and autonomous coding agents. It is a design + scaffolding + constraint-enforcement skill. It does NOT self-approve: every challenge goes through `ctf-verify` and an explicit human Product Owner gate before `APPROVED`.

Reference guides:
- Full constraints, rubric, unslop arsenal, acceptance rules: [constraints.md](references/constraints.md)
- Scaffold layout and `challenge.yml` template: [scaffold.md](references/scaffold.md)

---

## 1. Core Invariants (never violate)

1. **Product Owner Release Gate:** Authoring never constitutes approval. Releases, milestone sign-offs, and `APPROVED` status require explicit written human approval. Present results; wait.
2. **Strict Artifact Separation:** `public/` holds contestant-visible files ONLY. `src/` (generator), `private/` (answers/intermediates), and `solution/` (reference solver) are NEVER shipped. Every public doc/spec must match `src/` byte-for-byte.
3. **No Shortcut Leaks:** No ASCII/theme/date strings as cryptographic keys (CSPRNG entropy only, e.g. `secrets.token_bytes`); no range leaks, linear `y=ax+b` calibration leaks, trivial left-kernels, or `src/`/`private/` leakage.
4. **Bounded, Falsifiable Deception:** Deception must be distinguishable and deterministically falsifiable by both humans and AI (conflicting specs, failed calibrations, Rickroll dead ends). Never infinite loops, resource-exhaustion traps, or instructions that manipulate a contestant agent's security policy.
5. **Logical Solvability:** Every indispensable key, parameter, and convention is recoverable from contestant-facing evidence. No circular dependencies, no arbitrary guessing.
6. **Language Policy:** Zero Bengali/Bengali-Unicode (`U+0980`–`U+09FF`) anywhere in challenge text, code, comments, or docs. English/Latin only.

## 2. The 6 Unslop Principles (apply to every Hard/Insane challenge)

1. **Model reconstruction over algorithm recognition** — contestants must discover *which* mathematical/protocol model is active from calibration evidence, not match a renamed textbook primitive.
2. **Cross-domain coupling** — couple orthogonal domains so single-tool sweeps yield zero signal without cross-artifact correlation.
3. **High-entropy opaque gates + bounded forensic leaks** — protect payloads with standard authenticated primitives (AES-GCM, SHA-256 KDF) + real CSPRNG entropy; leak recovery only through bounded structural/forensic reconstruction.
4. **Cryptographic misdirection over prompt injection** — publish conflicting specs/decoy manuals that are deterministically falsifiable, never agent-policy attacks.
5. **Eliminate shortcut leaks** — audit for every class of accidental exposure before shipping.
6. **Measured blind hardness** — never infer difficulty from jargon; benchmark with a strictly blind `public/`-only solver and log time, tools, shortcuts.

## 3. 10-Stage Authoring Workflow

1. **Research** — technical concepts, comparable mechanisms, current AI solver capability for the category.
2. **Concept Generation** — produce 3–5 distinct concepts; compare on originality, fairness, AI-resistance, effort.
3. **Design Review** — recommend the best concept; **STOP for human approval** before building.
4. **Implementation** — challenge, generator (`src/`), assets, reference solver (`solution/`), tests (`tests/`).
5. **Verification** — solve from `public/` alone; hand to `ctf-verify`.
6. **Adversarial Review** — independent AI (4-level) + human testing.
7. **Improvement** — fix genuine flaws only; no pointless complexity.
8. **Packaging** — separate contestant (`public/`) and organizer packages; run the package allowlist scan.
9. **Approval** — present all results; **explicit human approval required**.
10. **State Sync** — update project state/decision logs.

## 4. Category Design Routing

Pick the central insight first, then apply the matching unslop pattern (full arsenal in `constraints.md`):

| Category | Default unslop pattern |
|---|---|
| Crypto | code-based decoding (RS/parity) · opaque gate + forensic reconstruction · hyperelliptic/MinRank · composable provenance commitments |
| Stego/Signal | multi-image spatial drift · STFT phase coding · QIM/spread-spectrum audio · cross-domain signal→visual keyed scatter |
| Rev | custom mutating bytecode VM (irregular opcodes) · MBA + embedded finite-field checks · prototype-bias decoys |
| Web | multi-hop source-docket discovery · server-enforced origin/auth · opaque-gate APIs (never client-only guards) |
| OSINT | de-identified tight framing + micro-infra triangulation · solar-azimuth/shadow math · controlled fictional org archives (no PII, no unstable third-party) |
| Misc | stateful interactive inference · contradictory-log correlation · non-commutative group puzzles |

## 5. Progressive Entry & Discovery (V2.0)

- **Progressive entry:** an approachable first stage (recognizable cipher/observation) gives an early win, not the final flag.
- **Minimal initial attachments:** 1–3 initial files; distribute further evidence through discoverable, organizer-controlled archives.
- **Progressive discovery:** `Discover -> Understand -> Solve -> Verify -> Continue` with objective checkpoints; never leak the full roadmap upfront.
- **Integrated OSINT:** optional/fictional investigative checkpoints every ~2–3 stages, organizer-controlled with an offline fallback.
- **Cross-modal evidence:** text/image/audio/geometry/binary describe ONE underlying problem.

## 6. Scoring Design Hooks

Design each challenge so `ctf-verify` can score it: target autonomous blind-solve time Hard ≥ 30 min, Insane ≥ 60 min; ensure a distinctive central insight (Rule 10); ensure the generator proves uniqueness (full rank / single matching calibration). Recommend a 0–1000 dynamic-decay value weighted by technical depth (30%), domain breadth (20%), AI-resistance (25%), human-gate necessity (15%), scarcity (10%).

## 7. Output

Produce: the concept comparison, the scaffolded challenge tree (`scaffold.md`), the generator + reference solver, the test plan, and a `reviews/` stub for `ctf-verify`. End with a one-line status and the explicit request for human approval — never declare the challenge approved.
