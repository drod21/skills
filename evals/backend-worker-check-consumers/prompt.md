---
name: backend-worker-check-consumers
tags: [backend-worker, slash, behavior, guard]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:backend-worker I renamed the `userId` field to `ownerId` in the GET /uploads response. The
server typecheck passes. Is that enough to hand it off?
