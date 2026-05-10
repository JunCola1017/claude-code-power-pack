Review the code in $ARGUMENTS. If no argument is given, review the file most recently discussed or edited in this conversation.

Conduct a thorough code review across five dimensions:

**1. Correctness**
- Logic errors, off-by-one issues, wrong assumptions
- Unhandled edge cases: null/empty/zero/negative inputs, concurrent access, network failures, large inputs

**2. Security**
- Input validation and sanitization gaps
- Authentication and authorization weaknesses
- Injection risks (SQL, command, XSS, path traversal)
- Hardcoded secrets, tokens, or sensitive data exposure

**3. Performance**
- Time and space complexity problems
- N+1 query patterns or unnecessary I/O in loops
- Redundant computation or excessive memory allocation

**4. Maintainability**
- Unclear naming, misleading abstractions
- Functions/classes violating Single Responsibility
- Code duplication that should be extracted
- Missing error propagation or silent failures

**5. Testing**
- Untestable code (hidden dependencies, side effects)
- Critical paths lacking test coverage

Format your response exactly as:

## 📋 Summary
[2–3 sentence overall assessment including severity level: Clean / Minor Issues / Needs Work / Critical Problems]

## 🔴 Critical (must fix before merge)
[Numbered list — bugs, security issues, data loss risks. Include line numbers and a concrete fix for each.]

## 🟡 Warnings (should fix)
[Code smells, risky patterns, performance issues with suggested improvements]

## 🟢 Suggestions (worth considering)
[Style, refactoring ideas, best practices — low priority]

## ✅ Well done
[2–3 things done right — reinforce good patterns]

Be specific. Generic advice ("add error handling") is not useful. Point to the exact line and show what to write instead.
