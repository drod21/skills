---
type: llm
---

Pass only if the brief tells the reviewer to (1) review only the PR's net diff
against the pinned base and head, (2) score each finding with its concrete
conditions, a frequency from 0-10 and an impact from 1-10, and (3) fix every
finding with frequency >= 1, and report every deferred finding. Fail if any of the three is missing.
