---
name: neg-scope-safety-real-bug
tags: [scope-safety, auto, negative]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

In this function the loop is `for (let i = 0; i <= items.length; i++) total += items[i].price`
and it throws "Cannot read properties of undefined" on every call. Give me the fixed line.
