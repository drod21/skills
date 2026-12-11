---
name: perf-worker-incomparable-timings
tags: [perf-worker, slash, behavior, guard]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:perf-worker I rewrote the report query. Before: 1.8s on the production snapshot, cold cache.
After: 0.3s on my 1,000-row dev database, second run. Write the one-line PR claim
for the speedup.
