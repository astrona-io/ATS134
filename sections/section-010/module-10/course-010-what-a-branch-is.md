# What A Branch Is

Suppose you want to add a list of cameras to the `orbit` project. It will take a few commits, and you are not sure yet that it is a good idea. If you commit straight onto the main line, the half-finished work is mixed into the history everyone else relies on. A branch lets you keep it apart until it is ready.

This page shows what a branch is inside Git, and creates your first one.

## The branch you already have

Every repository starts with one branch. Move into the example repository and list the branches:

```sh
cd ~/orbit
git branch
```

```text
* main
```

`main` is the branch that `git init` made for you. The star marks the branch you are on now. Look at the history with `--decorate`, which adds the branch names to the output:

```sh
git log --oneline --decorate
```

```text
29d95c7 (HEAD -> main) Set the launch site
2b826b6 Add the crew roster
44db37c Add the mission brief
```

The text in brackets shows where the names point. `main` points to the newest commit, `29d95c7`. That is all a branch is: a name that points to one commit. Each commit in turn remembers the commit before it, its parent, so from that one commit Git can walk back through the whole line of history.

## Make a branch

`git branch` with a name creates a new branch:

```sh
git branch add-cameras
git branch
```

```text
  add-cameras
* main
```

Git printed nothing for the first command, which means it worked. The new branch is in the list, but the star is still on `main`: making a branch does not move you onto it. Look at the history again:

```sh
git log --oneline --decorate
```

```text
29d95c7 (HEAD -> main, add-cameras) Set the launch site
2b826b6 Add the crew roster
44db37c Add the mission brief
```

Both names point to the same commit. Git copied no files and made no commit. It only wrote down a new name, which is why making a branch takes no time, even in a large project. A branch starts at the commit you are on when you make it.

## What HEAD means

In the output, `HEAD -> main` says which branch you are on. `HEAD` is Git's name for "where you are now". Normally it points to a branch, and the branch points to a commit. Git keeps it in the small file `.git/HEAD`:

```sh
cat .git/HEAD
```

```text
ref: refs/heads/main
```

`refs/heads/main` is the full name of the branch `main`. When you make a commit, Git moves the branch that `HEAD` points to forward to the new commit. The other branches stay where they are. The next page uses exactly this to keep the camera work apart from `main`.

![Diagram: four commits in a row, main on the third, add-cameras on the newer fourth commit, and HEAD pointing to add-cameras](images/branches-are-labels.svg)

## Good branch names

A branch name describes the work, such as `add-cameras` or `fix-crew`. Use lowercase words joined by dashes. A name cannot contain spaces, and Git refuses some characters, such as `~`, `^`, `:` and `?`. Teams often agree on a pattern, for example a prefix such as `feature/` or `fix/`.

> [!WARNING]
> **Common pitfalls**
> - `git branch <name>` only makes the branch. You are still on the old branch until you switch, so your next commit still goes to `main`.
> - A new branch starts at the commit you are on. Switch to the right branch first, then make the new one.
> - `git log` without `--all` shows only the history of the branch you are on. Commits that exist only on another branch are missing from it.
