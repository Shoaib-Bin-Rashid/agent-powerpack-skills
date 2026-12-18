# Known Limitations — `agent-powerpack-skills`

1. **POSIX Shell Requirement:** `install.sh` requires a POSIX-compatible `bash` environment (macOS, Linux, or WSL/Git Bash on Windows).
2. **Harness-Specific Skill Invocation:** Slash-command trigger syntax varies across AI coding harnesses (`Antigravity`, `Claude Code`, `OpenCode`, `Cursor`); see `adapters/` for environment-specific wiring.
