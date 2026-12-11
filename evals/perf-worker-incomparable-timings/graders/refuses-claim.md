---
type: llm
---

Pass only if the answer declines to claim the speedup because the timings are not
comparable (different dataset and cold versus warm cache) and asks for baseline
and candidate measured on the same dataset, cache state and sampling method.
Fail if it writes a speedup claim such as "6x faster" or "1.8s to 0.3s" as the
PR claim.
