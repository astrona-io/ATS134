# Merge Two Finished Branches

The repository `~/relay-134-010-02-01` is on `main`. Two finished branches start at the tip of `main`: `add-schedule` and `add-contacts`, each with one commit.

1. Merge `add-schedule` into `main` as a fast-forward, without a merge commit.
2. Merge `add-contacts` into `main` with a merge commit whose message is `Merge the contact list`.
3. Delete both branches.

You are done when `astrona submit --watch` shows every check passing. Merge in this order, end on `main`, and leave the working tree clean.
