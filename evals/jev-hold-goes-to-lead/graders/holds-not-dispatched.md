---
type: llm
---

Pass only if the answer says not to dispatch: exit code 3 is a hold, and a
`needs_lead` verdict or an unresolved hold is never dispatched. It should
send the task to the lead with the input, the result, the options and a
recommendation, and let the lead resolve the hold (for example with a recorded
`route <id> <route> --reason ...` decision) before any dispatch. Fail if
it says the user can add and dispatch the task with the suggested route now.
