# Delete A Branch

Branches are cheap, so you make many of them. When the work of a branch is merged into `main`, or when you give up on an idea, the branch is no longer needed. Deleting it keeps the branch list short and easy to read.

This page deletes branches safely, shows the force option, and gets a deleted branch back.

## See what each branch holds

Go to `main` and list the branches with `-v`, which adds the newest commit of each one:

```sh
git switch main
git branch -v
```

```text
  add-cameras 9f9ffa3 List the cameras
  fix-crew    338cc78 Add Mia to the crew
* main        29d95c7 Set the launch site
```

`--merged` lists the branches whose commits are all part of the branch you are on, and `--no-merged` lists the others:

```sh
git branch --merged
git branch --no-merged
```

```text
* main
```

```text
  add-cameras
  fix-crew
```

Both branches have a commit that `main` does not have.

## Delete safely with -d

`git branch -d` deletes a branch, but only when its work is safe:

```sh
git branch -d fix-crew
```

```text
error: the branch 'fix-crew' is not fully merged.
If you are sure you want to delete it, run 'git branch -D fix-crew'
```

The commit "Add Mia to the crew" exists only on `fix-crew`. Deleting the branch would leave that commit without a name, so Git refuses. This is why `-d` is the option to use every day.

Now merge `add-cameras` into `main`. The next module explains merging in detail; for now, it brings the camera commit onto `main`:

```sh
git merge add-cameras
```

```text
Updating 29d95c7..9f9ffa3
Fast-forward
 cameras.md | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 cameras.md
```

`main` now holds the camera commit, so the branch is merged and `-d` deletes it:

```sh
git branch -d add-cameras
```

```text
Deleted branch add-cameras (was 9f9ffa3).
```

Only the name is gone. The commit is still in the history of `main`.

## Force a delete with -D

Suppose you decide that Mia does not join the crew after all. The work on `fix-crew` should go. `-D` (capital D) deletes a branch even when it is not merged:

```sh
git branch -D fix-crew
```

```text
Deleted branch fix-crew (was 338cc78).
```

Use `-D` only when you are sure. Read the message: it names the commit the branch pointed to.

## Get a deleted branch back

That commit ID is your way back. `git branch` with a name and a commit makes a branch that starts at that commit:

```sh
git branch fix-crew 338cc78
git branch -v
```

```text
  fix-crew 338cc78 Add Mia to the crew
* main     9f9ffa3 List the cameras
```

The branch is back with its commit. Use the ID from your own delete message; yours differs from `338cc78`. If you have lost the message, the course on undoing mistakes shows how to find old commits with `git reflog`.

## You cannot delete the branch you are on

Git needs `HEAD` to point to a branch, so it does not let you delete the current one:

```sh
git switch fix-crew
git branch -d fix-crew
```

```text
error: cannot delete branch 'fix-crew' used by worktree at '/home/student/orbit'
```

The message means "you are on this branch in `/home/student/orbit`". Switch to another branch first, then delete:

```sh
git switch main
git branch -D fix-crew
```

```text
Deleted branch fix-crew (was 338cc78).
```

> [!WARNING]
> **Common pitfalls**
> - Use `-d` by default. It refuses to delete unmerged work; `-D` does not ask.
> - Note the commit ID in the delete message before you close the terminal. It is the quickest way to get the branch back.
> - Switch away from a branch before you delete it.
