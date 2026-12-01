# Summary

`git stash push` saves your uncommitted changes to tracked files, staged and unstaged, and cleans the working tree, so you can switch branches. `-m` adds a message, and `-u` includes untracked files. `git stash list` shows the stashes, newest first, as `stash@{0}`, `stash@{1}` and so on; `git stash show` lists their files, and `-p` shows the changes. `git stash pop` applies the newest stash to the branch you are on and drops it; `git stash apply` applies it and keeps it; `git stash drop` removes it. The `Dropped` message names the stash commit, and `git stash apply <id>` brings a dropped stash back.

A tag is a fixed name for one commit. `git tag <name>` makes a lightweight tag, which is only a name for a commit. `git tag -a <name> -m "<message>"` makes an annotated tag, which also stores the tagger, a date and a message; use it for releases. A commit at the end of the command tags that commit instead of the current one. `git tag` and `git tag -n` list tags, `git tag -l "<pattern>"` filters them, and `git tag -d` deletes one. A tag name is unique, a tag does not move, and you cannot switch to a tag as to a branch.

Key facts to remember:

- The stash round trip: `git stash push -m "..."`, switch, fix, switch back, `git stash pop`.
- `git show <tag>` starts with `tag` and `Tagger:` for an annotated tag, and with `commit` for a lightweight one.
- `git log --oneline --decorate` shows tags as `tag: <name>`.

<!-- astrona:playground:destroy -->
