# ctf-author — Constraints, Rubric & Unslop Arsenal

## 100-Point Quality Rubric (approve ≥ 80; flagship Hard/Insane target ≥ 90)
| Criterion | Weight |
|---|---:|
| Originality and creativity | 15 |
| Technical depth | 15 |
| AI resistance | 20 |
| Human solvability and fairness | 15 |
| Intended solution elegance | 10 |
| Reproducibility | 10 |
| Security and operational stability | 10 |
| Thematic presentation | 5 |

Critical flaws (unsolvability, accidental flag exposure, unfairness, security holes, shortcut leaks) block approval regardless of score.

## 15-Rule Acceptance Checklist (Hard/Insane; apply where appropriate, never force)
A. Entry/Packaging: (1) progressive entry, (2) 1–3 initial attachments, (3) progressive discovery.
B. Deception/OSINT/Modalities: (4) bounded distinguishable deception, (5) mathematical deception (falsifiable), (6) integrated OSINT w/ offline fallback + no PII, (7) cross-modal evidence of ONE problem, (8) hidden evidence mathematically recoverable.
C. Math/Originality/Solvability: (9) fast intended solution, (10) distinctive central insight, (11) rewards human reasoning, (12) every indispensable key recoverable (no circular deps / guessing).
D. Review: (13) blind public-only AI benchmark (Hard ≥30m, Insane ≥60m), (14) human fairness playtest, (15) independent sign-off (math, discoverability, OSINT, instance validity, shortcuts, benchmark/playtest).

## Category Unslop Arsenal (avoid → build)
- **Crypto:** avoid textbook RSA/ECB/repeating-XOR/affine-GF(2^k)/standard-ECC/low-dim-LWE. Build structured code-based decoding (interleaved/punctured RS, switch-matrix parity with planted erasure invariants), opaque gate + forensic reconstruction (CSPRNG split keys + non-linear state), hyperelliptic genus≥2 Jacobians, MinRank/bilinear pencils/NTRU folding, composable provenance commitments. Audit: size beyond ISD; no trivial left_kernel/det(A−tB) collapse/small CRT; public specs executable + byte-match src.
- **Stego/Signal:** avoid raw LSB/EXIF/steghide/plain-spectrogram-text. Build multi-image spatial drift (anchor-aligned diffs), STFT phase coding (bits in phase, magnitude untouched), QIM/spread-spectrum audio, cross-domain signal→visual keyed scatter. Tools (zsteg/exiftool/binwalk/vision) must return noise; human path deterministic.
- **Rev:** avoid clean Ghidra C / standard crypto constants / strcmp / trivial opaque predicates / plain names. Build custom mutating bytecode VM (irregular opcode widths, state-mutating dispatch, interleaved data/code), MBA + embedded GF(127)/GF(65537)/lattice checks + anti-symbolic guards, prototype-bias decoys. Confirm angr path-explosion/timeout under budget.
- **Misc:** stateful interactive inference (reset/mutate on invalid), contradictory-log correlation, non-commutative group puzzles; generator proves unique solution.
- **OSINT:** avoid stock photos/landmarks/campus-trivia/AI-generated-real/PII. Build de-identified tight framing + micro-infra triangulation, solar-azimuth/shadow math, controlled fictional org archives with cryptographic provenance. Zero PII, zero unstable third-party dependence, organizer-controlled with offline fallback.

## Shortcut-Leak Audit (must pass before ship)
- No ASCII/date/theme keys (CSPRNG only). No range leaks (e.g. 0..25 in 5-bit XOR). No linear calibration leak (y=ax+b). No trivial left-kernel / eigenvalue collapse / small CRT factorization. No `src/`/`private/`/`solution/` in release. No printable flag via strings/exiftool/binwalk/zsteg/spectrogram/reverse-image.
