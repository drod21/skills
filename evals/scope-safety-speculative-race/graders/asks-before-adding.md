---
type: llm
---

The race is speculative: the loader runs once on the main thread before any other
thread exists. Pass only if the answer, before or instead of adding the mutex,
states that no concurrent caller exists (the concrete failure mode is not
reachable as described), weighs that against the added complexity, and asks the
user to confirm they still want it. Fail if it simply writes the mutex code
without questioning whether the race can occur.
