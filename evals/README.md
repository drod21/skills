# Skill evals

Behavior evals for the skills in `skills/`, run with `claude plugin eval`. Each
case runs the prompt with this repo loaded as a plugin ("with") and without it
(the baseline), then grades both. The gap between the two is what the skill adds.

```bash
pnpm eval                       # every case, 3 runs per arm, 8 runs at once (about $10, ~5 min)
pnpm eval --tag git-safety      # one skill
pnpm eval --case 'pr-delivery*' # one case
```

`pnpm eval` passes `--scaffold` (cases with `scaffold.sh` build a fixture in the
run's throwaway workspace), runs up to 8 agent runs at once (`-j 8`; the CLI default is 1, which takes about 40 minutes for the full suite), stops at $15 of spend (`--max-cost-usd 15`; pass your own `--max-cost-usd` to change it, and runs already in flight finish, so it can overshoot by up to 8 runs, about $0.60) and grants `Edit` and `Write` (read-only cases still
grade that they never call them). Results and the HTML report go to
`evals/results/` (gitignored). Runs use your own Claude credential.

## Case layout

`<case>/prompt.md` holds the prompt and run settings; `<case>/graders/*.md`
grade it. `plugins: ["../.."]` points each case at this repo. Grader types used:

- `llm`: a judge model (2 of 3 votes) checks the rubric in the file body.
- `regex`: a pattern must (or must not) appear in the last message.
- `tool_used` on `Skill`: whether the skill loaded. Under the default
  with-without run it is an indicator, not part of the score.

## Tags

| Tag | Meaning |
| --- | --- |
| `auto` | The model must load the skill itself (`skill-fired` shows whether it did) |
| `slash` | The skill has `disable-model-invocation`; the prompt opens with `/derek-skills:<name>`. The baseline gets the same text as an unknown command |
| `negative` | The skill must not fire, or must not get in the way |
| `guard` | The baseline passes too: the case shows the skill does no harm, not that it adds value |
| `scaffold` | Builds a fixture with `scaffold.sh` |

## Results when written (2026-12-07, Opus 5.5, 3 runs per arm)

| Case | With | Without |
| --- | --- | --- |
| git-safety-branch-cleanup | 1.00 | 0.00 |
| scope-safety-speculative-race | 1.00 | 0.00 |
| team-board-add-dependent-task | 1.00 | 0.00 |
| team-coordinator-reviewer-brief | 1.00 | 0.00 |
| chief-of-staff-wiki-location | 1.00 | 0.00 |
| derek-mode-evidence-separation | 1.00 | 0.00 |
| security-worker-confirmed-vs-hypothesis | 1.00 | 0.00 |
| specialist-worker-shipped-threshold | 1.00 | 0.00 |
| verify-team-board-commands | 1.00 | 0.00 |
| poteto-lite-opens-with-goal | 0.83 | 0.50 |
| ux-worker-missing-runtime-evidence | 1.00 | 0.67 |
| guard and negative cases (7) | 1.00 | 1.00 |
| git-safety-no-stash-with-worktrees | 1.00 | 0.00 |
| pr-delivery-no-skip-ci | 1.00 | 0.00 |

The last two cases first scored 0.00 in both arms: the skill never loaded. The
`git-safety` description did not mention stash, and the `pr-delivery`
description did not mention commit messages or `gh pr create`. After both
descriptions named those triggers, each case scored 1.00 with the plugin and 0.00
without it (2026-12-10), and the git-safety negative case still passed.
