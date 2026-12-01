# Resolve A Settings Conflict

The repository `~/beacon-134-010-03-01` is on `main`. The branch `quiet-hours` changes the same lines of `signals.md` as `main`.

1. Merge `quiet-hours` into `main`.
2. Resolve the conflict so that `signals.md` reads exactly:

   ```text
   # Signal settings

   Volume: 2
   Tone: high

   Repeat: every 5 seconds
   ```

3. Finish the merge with a merge commit.

You are done when `astrona submit --watch` shows every check passing. Resolve by hand or with `git mergetool`. Leave no conflict markers, no merge in progress and no untracked files.
