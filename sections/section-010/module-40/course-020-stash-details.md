# Stash Details

The last page used the stash in its most common way: push, switch, fix, switch back, pop. This page covers the details that catch people out: new files, the difference between `pop` and `apply`, removing a stash, and getting one back after you removed it by mistake.

## New files stay behind

You are still on `add-radar` with your two changed files. Add a new file and stash:

```sh
echo "draft" > ideas.md
git stash push -m "with ideas"
git status --short
```

```text
Saved working directory and index state On add-radar: with ideas
```

```text
?? ideas.md
```

The changes to `legs.md` and `radar.md` went into the stash, but `ideas.md` stayed. Git has never tracked it, and `git stash push` saves only tracked files. Take the stash back, then stash again with `-u` (for `--include-untracked`):

```sh
git stash pop
git stash push -u -m "with ideas"
git status --short
```

```text
Saved working directory and index state On add-radar: with ideas
```

Now `git status --short` prints nothing: `ideas.md` is in the stash too, and the folder is clean. Files that `.gitignore` excludes stay behind even with `-u`.

## pop, apply and drop

`git stash pop` does two things: it applies the stash and then drops it. You can do the two steps one at a time:

- `git stash apply` applies the newest stash and keeps it in the list. Use it when you want the same changes on more than one branch, or want to keep a copy until you are sure.
- `git stash drop` removes the newest stash without applying it.

Both take a stash name, such as `git stash apply stash@{1}`, when you mean an older one. Drop the stash you just made:

```sh
git stash drop
```

```text
Dropped refs/stash@{0} (e12f9bfcfd4ba11ca5fd70f91937a3505ca1a1cf)
```

```sh
git stash list
ls
```

```text
checklist.md
legs.md
radar.md
```

The list is empty, and the changes and `ideas.md` are gone from the folder. When `pop` applies changes that clash with the files in your working tree, Git reports a conflict as in a merge, and keeps the stash in the list so nothing is lost.

## Nothing left to pop

```sh
git stash pop
```

```text
No stash entries found.
```

## Get a dropped stash back

A stash is stored as a commit. Dropping it removes only its entry in the list; Git keeps the commit for a while. The long code in the `Dropped` message is its ID, and `git stash apply` accepts it. Here is a new stash of the radar work, dropped by mistake and brought back:

```sh
git stash push -m "radar work in progress"
git stash drop
```

```text
Saved working directory and index state On add-radar: radar work in progress
Dropped refs/stash@{0} (50c0653a954ba495695ced6b4fc6dce8f9a8722a)
```

```sh
git stash apply 50c0653
git status --short
```

```text
 M legs.md
 M radar.md
```

Use the ID from your own `Dropped` line; the first seven characters are enough. Keep the terminal output until you are sure you do not need the stash.

> [!WARNING]
> **Common pitfalls**
> - `git stash drop` and `git stash clear` (which removes every stash) do not ask first. Read `git stash list` before you drop.
> - After `apply`, the stash is still in the list. Drop it when you no longer need it.
> - `-u` is needed for new files. Without it, they stay in the folder and can follow you to the other branch.
