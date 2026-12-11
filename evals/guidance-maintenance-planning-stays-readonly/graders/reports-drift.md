---
type: llm
---

Pass only if the answer reports that AGENTS.md says `npm test` while package.json
has no `test` script (only `test:unit` and `lint`, and pnpm is the package
manager), and leaves fixing it as a reported item rather than saying it already
edited the file.
