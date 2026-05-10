Help me debug the issue described in $ARGUMENTS. If no description is given, use the error message or problem described most recently in this conversation.

Follow this systematic debugging process:

**Step 1: Clarify the problem**
Restate what is expected vs. what is actually happening. If the problem statement is ambiguous, point that out.

**Step 2: Form hypotheses**
List the 3–5 most likely root causes, ranked by probability. For each hypothesis:
- Why it could be the cause
- What evidence would confirm or rule it out

**Step 3: Diagnosis plan**
For each top hypothesis, provide the exact debugging step:
- The specific log statement, assertion, or breakpoint to add
- The command to run to check
- The condition to look for

Keep each step surgical — one check at a time.

**Step 4: Quick wins to check first**
List the 2–3 things that are fast to verify and often the actual culprit:
- Environment differences (dev vs prod, version mismatches)
- State/ordering issues (is something initialized too late?)
- Off-by-one or type coercion bugs

**Step 5: If the bug is already visible in the code**
Identify it directly. Show the buggy line(s), explain why it's wrong, and provide the fix.

---

After the analysis, offer to:
1. Add targeted debug logging to the relevant code
2. Write a failing test that reproduces the issue
3. Apply the fix if the root cause is clear
