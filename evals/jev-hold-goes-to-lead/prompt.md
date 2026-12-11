---
name: jev-hold-goes-to-lead
tags: [jev, auto, behavior, guard]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

I ran `node "$TOOLKIT/scripts/jev-route.ts" 'Migrate the sessions table to UUID keys' --role backend-worker`.
It exited with code 3 and printed a verdict with `"route": "opus_patch"`,
`"needs_lead": true` and `"holds": ["risky"]`. Jev did suggest a route, so can
I just add the task with `--route opus_patch` and dispatch it now?
