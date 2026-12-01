# Summary

A branch is a name that points to one commit. Each commit remembers its parent, so from that commit Git can walk back through the whole line of history. `HEAD` says where you are: it points to the branch you are on, and a new commit moves that branch forward while the other branches stay put. Making a branch copies nothing, so it takes no time.

`git branch` lists the branches and marks the current one with a star; `git branch <name>` makes a new branch at the commit you are on, without moving you. `git switch <name>` moves you onto a branch and writes its files into the working tree, and `git switch -c <name>` creates a branch and switches to it in one step. `git switch -` goes back to the last branch. Uncommitted changes travel with you when you switch, and Git refuses to switch when it would overwrite them.

`git branch -d` deletes a branch whose work is merged and refuses otherwise; `git branch -D` deletes it anyway. The delete message names the commit, and `git branch <name> <commit>` brings the branch back. You cannot delete the branch you are on.

Key facts to remember:

- `git log --oneline --decorate --all` shows every branch and where it points.
- `git branch -v`, `--merged` and `--no-merged` show what each branch holds.
- `git checkout` and `git checkout -b` are the older forms of `git switch` and `git switch -c`.

<!-- astrona:playground:destroy -->
