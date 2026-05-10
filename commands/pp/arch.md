Review the architecture and design of $ARGUMENTS. If no argument is given, review the codebase or module most recently discussed.

This is a high-level design review — not a line-by-line code review. Focus on structure, abstractions, and long-term maintainability.

**Analyze across these dimensions:**

**1. Separation of concerns**
- Are responsibilities clearly divided between components?
- Is business logic leaking into presentation or data layers?
- Are there god classes/modules that know too much?

**2. Dependency structure**
- Map out what depends on what
- Are dependencies pointing in the right direction? (high-level → low-level, not the reverse)
- Are there circular dependencies?
- Is the code testable in isolation (can you unit test without the full system)?

**3. Abstraction quality**
- Do the interfaces and abstractions match the problem domain?
- Are there leaky abstractions (implementation details bleeding through)?
- Are abstractions at consistent levels (mixing high-level and low-level in the same function)?

**4. Extensibility**
- How hard is it to add a new feature without changing existing code?
- Are extension points obvious or buried?
- Is there unnecessary coupling to specific implementations?

**5. Operational concerns**
- How would you debug a production issue?
- Is observability (logging, metrics, tracing) considered?
- How does this behave under failure (one component down, slow DB, etc.)?

---

## 📐 Architecture Summary
[Current structure in 3–4 sentences — what it is, what it does well]

## 🏗 Design Issues
[Ranked by impact — each with: the problem, why it matters, and the direction to fix it]

## 💡 Refactoring roadmap
[If you were to improve this incrementally, what would be the safe order of changes?]

## ✅ Solid design decisions
[What architectural choices are sound and worth preserving]
