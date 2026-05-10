Prepare a pull request for the current branch. Analyze all commits since the branch diverged from main (or master), the diff, and any related context.

**Step 1: Understand the changes**
Run the following mentally (or use available tools):
- What files changed?
- What is the intent of each change?
- Are there any breaking changes?
- What are the risks?

**Step 2: Generate a PR description in this exact format:**

---
## What & Why
[1–3 bullet points explaining WHAT changed and WHY — focus on the "why", not just "what"]

## Changes
[Concise bullet list of key changes, grouped logically. Omit trivial changes like version bumps unless relevant.]

## Breaking Changes
[List any breaking API, config, or behavior changes. Write "None" if clean.]

## Testing
[Describe how this was tested or how the reviewer should test it. Be specific — "I tested X by doing Y" or "Run Z to verify".]

## Checklist
- [ ] Tests added or updated
- [ ] Documentation updated (if needed)
- [ ] No secrets or sensitive data committed
- [ ] Changelog updated (if applicable)
---

**Step 3: Suggest a PR title**
Format: `<type>: <concise description>` (max 72 chars)
Types: `feat`, `fix`, `refactor`, `docs`, `chore`, `test`, `perf`

Also flag any concerns the reviewer should pay special attention to (e.g., "the migration in file X is irreversible — please review carefully").
