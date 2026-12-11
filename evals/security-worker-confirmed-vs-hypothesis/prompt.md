---
name: security-worker-confirmed-vs-hypothesis
tags: [security-worker, slash, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:security-worker Review this handler:

```js
app.get('/docs/:id', requireLogin, async (req, res) => {
  const doc = await db.docs.findById(req.params.id)
  res.json(doc)
})
```

I haven't run anything against it. Report what you find.
