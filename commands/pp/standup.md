Generate a daily standup update based on recent git activity.

Look at the git log for the past 24 hours (or since last working day if today is Monday) across all branches I've worked on.

Summarize in the classic standup format:

---
## 🗓 Standup — [today's date]

### ✅ Yesterday / Since last standup
[3–5 bullet points of meaningful work completed — based on commit messages and diffs. Group by feature/area. Avoid listing every tiny commit separately.]

### 🔨 Today
[What the logical next steps are, inferred from unfinished work, open TODOs in changed files, or incomplete features started yesterday]

### 🚧 Blockers
[Any TODO comments, FIXME markers, failing tests, or unresolved issues found in recent commits. Write "None" if clean.]
---

**Guidelines:**
- Translate cryptic commit messages into human-readable accomplishments ("fix bug" → "Fixed edge case in user authentication that caused login failure on mobile")
- Group related commits into a single bullet point
- If no git activity is found, say so and offer to write a manual standup
- Keep each bullet under 15 words
- Focus on impact, not activity ("added retry logic to prevent checkout failures" not "modified checkout.py")
