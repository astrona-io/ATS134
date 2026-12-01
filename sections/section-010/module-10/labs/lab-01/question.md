# Work On A Feature Branch

The repository `~/orbit-134-010-01-01` has three commits on `main` and an old branch, `old-sketch`, whose work is already part of `main`.

1. Create the branch `add-antenna` from `main` and switch to it.
2. On `add-antenna`, add the file `antenna.md` and commit it with the message `Describe the antenna`. This is the only new commit.
3. Switch back to `main`.
4. Delete the branch `old-sketch`.

You are done when `astrona submit --watch` shows every check passing. Do not commit to `main`, do not merge `add-antenna`, and leave the working tree clean.
