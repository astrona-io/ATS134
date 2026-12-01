# Ship A Hotfix Mid-Feature

The repository `~/lander-134-010-04-01` is on the branch `add-sensors`, with an unfinished change in `sensors.md`. The release `v1.0.0` is tagged on `main`. The landing checklist on `main` has the typo `Chek the fuel.`

1. Put the unfinished change aside without committing it.
2. On `main`, correct the typo to `Check the fuel.` in one commit with the message `Fix the checklist typo`. Change nothing else.
3. Tag the fix as `v1.0.1` with an annotated tag whose message is `Hotfix release 1.0.1`.
4. Go back to `add-sensors` and restore the unfinished change.

You are done when `astrona submit --watch` shows every check passing. Do not commit on `add-sensors`, leave `v1.0.0` unchanged, and end with an empty stash list.
