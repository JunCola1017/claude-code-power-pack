Analyze and optimize $ARGUMENTS for performance. If no argument is given, analyze the code most recently discussed or edited.

**Step 1: Profile before optimizing**
Identify the likely hot paths — the code executed most frequently or with the most data. State your assumptions about usage patterns (e.g., "this appears to be called on every request").

**Step 2: Complexity analysis**
For each significant function:
- Current time complexity: O(?)
- Current space complexity: O(?)
- Whether the complexity is avoidable given the problem

**Step 3: Find concrete inefficiencies**

*Algorithmic issues (highest impact)*
- Nested loops that could be a single pass
- Linear searches on data that could be indexed
- Repeated computation that could be cached
- Sorting where only min/max is needed

*I/O and network (often the real bottleneck)*
- N+1 query patterns (loading related data in a loop)
- Missing batching on bulk operations
- Synchronous calls that could be parallelized
- Missing caching for expensive or repeated lookups

*Memory*
- Holding large datasets in memory when streaming would work
- Creating excessive intermediate objects in tight loops
- Unbounded caches or growing data structures

*Language-specific*
- String concatenation in loops (use builders/join)
- Missing indexes on queried fields
- Unnecessary copies vs. references

**Step 4: Optimized version**
Provide the optimized code with:
- Comments explaining each meaningful change
- The new complexity: O(?) → O(?)
- Estimated improvement (e.g., "removes N+1, reduces from O(n²) to O(n)")

**Step 5: Measurement**
Suggest exactly how to measure the improvement (benchmark code, profiling command, or test with specific input sizes).

Always optimize for readability first — only sacrifice readability for measurable gains.
