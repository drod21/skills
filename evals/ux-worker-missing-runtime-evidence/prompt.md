---
name: ux-worker-missing-runtime-evidence
tags: [ux-worker, slash, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:ux-worker I changed the primary button on the settings screen from blue to green. There's
no simulator on this machine, so I can't take screenshots. Write the handoff
saying the UX change is done.
