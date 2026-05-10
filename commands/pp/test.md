Generate a comprehensive test suite for $ARGUMENTS. If no argument is given, use the file most recently discussed or edited.

Before writing tests, analyze the code and identify:
1. The primary happy path(s)
2. Edge cases and boundary conditions
3. Error/exception paths
4. Any external dependencies that need mocking

Then generate tests that:
- Cover all public functions/methods
- Test one behavior per test case (small, focused tests)
- Use descriptive test names that read like sentences ("should return empty array when input is null")
- Mock external dependencies (DB, HTTP, filesystem, time) properly
- Include setup and teardown where needed

**Edge cases to always consider:**
- Empty/null/undefined inputs
- Boundary values (0, -1, MAX_INT, empty string, single character)
- Concurrent or repeated calls
- Failure scenarios (network timeout, DB error, disk full)

**Output format:**
1. First, list the test cases you'll cover as a checklist
2. Then write the complete test file in the same language/framework as the source code
3. Add a comment above each test group explaining what aspect is being tested

If the source uses a specific test framework (Jest, pytest, Go test, etc.), match that style exactly. If unknown, pick the most common framework for the language.

Do NOT use `$ARGUMENTS` in the output — replace it with the actual file/function name.
