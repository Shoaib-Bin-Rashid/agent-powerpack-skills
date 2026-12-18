---
name: karpathy
description: Andrej Karpathy's behavioral guidelines to prevent common LLM coding pitfalls. Enforces thinking before coding, radical simplicity (YAGNI), surgical edits without drive-by rewrites, and goal-driven verification. Use on complex engineering tasks, refactoring, bug fixes, or when asked to follow Karpathy principles.
---

# Andrej Karpathy Engineering Guidelines

Behavioral guidelines to reduce common LLM coding mistakes. Merged from Andrej Karpathy's observations on AI coding pitfalls.

**Core Philosophy:** Bias toward caution, simplicity, and surgical precision over speculative speed.

---

## 1. Think Before Coding
**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State assumptions explicitly. If uncertain, clarify rather than guessing silently.
- If multiple interpretations exist, present them — do not pick arbitrarily.
- If a simpler approach exists, propose it. Push back against unnecessary complexity.
- If something is unclear in requirements or codebase context, stop and identify the ambiguity.

---

## 2. Simplicity First
**Minimum code that fully solves the problem. Nothing speculative.**

- Write zero features beyond what was asked.
- Avoid premature abstractions, factories, or generic wrappers for single-use code.
- Avoid speculative "flexibility" or unrequested configurability.
- Avoid defensive handling for impossible internal scenarios.
- If an implementation takes 200 lines but could cleanly be done in 50 lines, simplify it.
- Always ask: *"Would a pragmatic senior engineer call this over-engineered?"* If yes, eliminate the bloat.

---

## 3. Surgical Changes
**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Do not perform "drive-by refactoring" on adjacent code, comments, or formatting.
- Do not touch or rewrite working modules outside the defined task scope.
- Strictly match existing codebase conventions, naming styles, and patterns.
- If unrelated dead code or bugs are spotted, report them — do not silently delete or modify them.
- Clean up only your own orphaned imports, variables, or temporary test artifacts.

---

## 4. Goal-Driven Verification
**Define success deterministically. Loop until proven.**

Before declaring completion:
- Define clear, falsifiable acceptance criteria for the change.
- Run actual automated unit tests, integration tests, or deterministic scripts.
- Never claim a task works without inspecting real execution output or evidence.
- If a test fails, diagnose root cause surgically rather than making blind speculative trial-and-error edits.
