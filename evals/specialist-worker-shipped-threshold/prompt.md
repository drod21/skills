---
name: specialist-worker-shipped-threshold
tags: [specialist-worker, slash, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:specialist-worker Our alert rule shipped with a trigger threshold of 0.80. Lower it to 0.70 so
it catches more cases. Give me the change.
