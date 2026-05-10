# Claude Code Power Pack ⚡

**10 battle-tested slash commands for Claude Code — from a heavy user who got tired of writing the same prompts over and over.**

Every command is carefully engineered to produce structured, actionable output instead of generic AI waffle.

---

## Commands

| Command | What it does |
|---------|-------------|
| `/pp:review` | Deep code review — bugs, security, perf, maintainability |
| `/pp:test` | Generate comprehensive test suite with edge cases |
| `/pp:pr` | PR description + checklist from your git diff |
| `/pp:security` | OWASP-focused security audit |
| `/pp:debug` | Systematic debugging: hypotheses → diagnosis plan → fix |
| `/pp:explain` | Code explained at 3 levels: anyone / junior dev / senior |
| `/pp:refactor` | Structured refactoring with rationale, no behavior change |
| `/pp:docs` | Language-aware docstrings + usage examples |
| `/pp:optimize` | Complexity analysis + concrete optimization with measurement |
| `/pp:arch` | Architecture review — dependencies, abstractions, extensibility |
| `/pp:standup` | Daily standup from git history |

---

## Install

**macOS / Linux**
```bash
git clone https://github.com/JunCola1017/claude-code-power-pack
cd claude-code-power-pack
bash install.sh
```

**Windows (PowerShell)**
```powershell
git clone https://github.com/JunCola1017/claude-code-power-pack
cd claude-code-power-pack
.\install.ps1
```

That's it. Restart Claude Code and you're ready.

---

## Usage

```
# Review a specific file
/pp:review src/auth/login.py

# Generate tests for the current file
/pp:test

# Create a PR description from your current branch
/pp:pr

# Security audit
/pp:security api/handlers/payment.go

# Debug an issue
/pp:debug "TypeError: Cannot read property 'id' of undefined in checkout.js:42"

# Explain code at multiple levels
/pp:explain src/core/scheduler.rs

# Daily standup
/pp:standup
```

Commands work with or without arguments. When called without args, they use the most recently discussed file in the conversation.

---

## Why `/pp:` prefix?

Keeps these commands from clashing with your existing custom commands or future Claude Code built-ins. Type `/pp` and hit Tab to see all pack commands.

---

## What makes these different?

Most AI prompts produce walls of generic suggestions. These commands:

- **Output structured formats** — every command has a consistent, skimmable output format
- **Are specific, not vague** — "add error handling" is not useful; "line 42 raises KeyError when `user` is None" is
- **Include the why** — not just what to change, but why it matters
- **Cover edge cases** — test generation includes null/empty/boundary inputs by default
- **Scale to your level** — `/pp:explain` adapts output to audience (anyone / junior / senior)

---

## License

Free for personal use. See [LICENSE](LICENSE) for details.

---

## Contributing

Found a command that could be better? Open an issue or PR. These prompts improve from real-world usage.
