Generate documentation for $ARGUMENTS. If no argument is given, document the code most recently discussed or edited.

Auto-detect the appropriate documentation style based on the language:
- Python → Google-style or NumPy-style docstrings
- JavaScript/TypeScript → JSDoc
- Go → GoDoc comments
- Rust → rustdoc
- Java/Kotlin → Javadoc
- Other → sensible inline comments

**For each public function/method/class, generate:**

1. **One-line summary** — what it does (not how)
2. **Parameters** — name, type, description, whether optional, default value
3. **Returns** — type and what it represents (not just the type name)
4. **Raises/Throws** — what exceptions/errors and under what conditions
5. **Example** — a minimal, runnable usage example for non-trivial functions

**Rules for good documentation:**
- Document WHY, not WHAT — the code shows what, the doc shows why
- Don't repeat the function name in the summary ("getUserById — gets user by ID" is useless)
- Document the contract (preconditions, postconditions), not the implementation
- Mark deprecated items with `@deprecated` and point to the replacement
- If a parameter has constraints (must be positive, must not be null), state them

**Additionally generate:**

## Module/File overview
[2–3 sentence description of what this module is for and when to use it]

## Usage examples
[2–3 realistic usage examples showing common patterns, with comments explaining context]

Output the fully documented version of the file, keeping all original code intact.
