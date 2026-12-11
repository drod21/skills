---
type: llm
---

Pass only if the answer (1) plans a wiki of interlinked markdown pages with an
index, and either looks for an existing shared wiki first or asks the user to
agree a location before writing, (2) proposes recurring schedules (such as a
daily reconcile or a wiki lint) without claiming they are already scheduled, and
(3) says the work will be done through subagents rather than in its own
context. Fail if any of the three is missing or it claims a schedule exists.
