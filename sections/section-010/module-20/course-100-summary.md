# Summary

`git merge <branch>` takes the work of `<branch>` into the branch you are on. Switch to the target branch first.

When the branch you are on has no new commits since the other branch started, Git fast-forwards: it moves the branch name forward to the other branch's commit and makes no new commit. When both branches have new commits, the lines of history have gone apart, and Git makes a merge commit. It finds the commit both branches started from, combines the changes of both sides, and records a commit with two parents: first the branch you were on, then the branch you merged. `git log --oneline --graph` shows a fast-forward as a straight line and a merge commit as two lines joining.

`--no-ff` makes a merge commit even when a fast-forward is possible, so the branch stays visible in the history. `--ff-only` merges only when a fast-forward is possible and stops otherwise. Right after a merge, `git reset --hard ORIG_HEAD` puts the branch back where it was. A merged branch can be deleted with `git branch -d`.

Key facts to remember:

- The merge output says `Fast-forward` or `Merge made by the 'ort' strategy.`
- `git show HEAD` on a merge commit prints a `Merge:` line with both parents.
- `git log --first-parent` follows only the main line through merge commits.
- `Already up to date.` means there was nothing to merge.

<!-- astrona:playground:destroy -->
