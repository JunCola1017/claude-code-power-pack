Refactor $ARGUMENTS. If no argument is given, refactor the code most recently discussed or edited.

**Before touching anything, analyze:**
1. What is this code's responsibility?
2. What are its inputs, outputs, and side effects?
3. What must NOT change (behavior that callers depend on)?

**Identify refactoring opportunities across these dimensions:**

**Naming**
- Rename variables/functions whose names don't match their purpose
- Replace boolean flags with enums or named constants when meaning is unclear

**Function size and responsibility**
- Extract functions for logic that can be named and reused
- Each function should do one thing and do it well
- Aim for functions that fit on screen without scrolling

**Duplication**
- Extract repeated logic into shared functions or constants
- DRY applies to logic and intent, not just syntax

**Complexity**
- Flatten deeply nested conditionals (early returns, guard clauses)
- Simplify complex boolean expressions with named variables
- Replace magic numbers/strings with named constants

**Error handling**
- Make error paths explicit instead of silent
- Ensure errors are handled at the right level of abstraction

---

**Output format:**

## Analysis
[What this code does and what makes it hard to maintain]

## Refactoring plan
[Numbered list of specific changes, from highest to lowest impact]

## Refactored code
[The complete refactored version, preserving all existing behavior]

## What changed and why
[Brief explanation of each meaningful change — the "why", not just the "what"]

## Preserved behavior
[Confirm what hasn't changed and why it's safe to refactor]

Do NOT change behavior. If you see a bug, note it separately but don't "fix" it as part of the refactor.
