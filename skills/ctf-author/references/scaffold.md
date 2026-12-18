# ctf-author — Challenge Scaffold

## Directory layout (`challenges/<category>/<challenge-id>/`)
```
<challenge-id>/
  README.md            # internal overview, status, intended solution summary (NEVER shipped)
  challenge.yml        # CTFd-compatible metadata
  public/              # contestant-visible artifacts ONLY
  src/                 # generator / source (NEVER shipped)
  private/             # answers, keys, intermediate secrets (NEVER shipped)
  solution/
    solve.py           # reference solver: runs from an isolated copy of public/ ONLY
  tests/               # generator invariant + uniqueness tests
  reviews/
    ai-review.md       # 4-level AI benchmark evidence (filled by ctf-verify)
```

## `challenge.yml` template
```yaml
name: "<Title>"
category: "crypto"            # crypto|rev|pwn|web|forensics|stego|osint|misc
difficulty: "Insane"          # Easy|Medium|Hard|Insane
author: "R3D_XplOiT"
description: |
  <contestant-facing prompt — progressive entry, no roadmap leak>
flag_format: "RUETCTF{...}"
flag_mode: "static"           # static | dynamic-per-team (see FUTURE_dynamic_flags)
value: 975                    # 0-1000 dynamic-decay recommendation
tags: ["crypto", "forensics", "osint"]
files:                        # public/ artifacts only
  - public/<attachment>
hidden_until: null            # optional unlock gate
```

## Author checklist before handing to ctf-verify
- [ ] `public/` contains only contestant files; `README.md`, `src/`, `private/`, `solution/` excluded from release.
- [ ] Every public formula/polynomial/format/date matches `src/` byte-for-byte.
- [ ] `solution/solve.py` runs green in a directory containing only a copy of `public/`.
- [ ] `tests/` prove instance uniqueness (full rank / single matching calibration).
- [ ] Keys from CSPRNG; no theme/ASCII/date key material.
- [ ] Deception decoys are deterministically falsifiable.
- [ ] OSINT (if any) has an organizer-controlled offline fallback; no PII.
