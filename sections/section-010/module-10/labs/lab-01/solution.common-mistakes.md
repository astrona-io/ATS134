---
title: Common Mistakes
order: 2
summary: How to fix a commit on the wrong branch, a wrong message and other mistakes that keep a check red.
---

# Common Mistakes

Each mistake below keeps one check red. Each fix takes a few commands.

## The commit went to main

You ran `git branch add-antenna` without switching, or you switched back too early, so `git commit` printed `[main ...]`. Move the commit to the right branch: make the branch at the new commit, then move `main` back to its starting commit `5a7f27b`:

```sh
git branch add-antenna
git reset --hard 5a7f27b
```

If `add-antenna` already exists, delete it first with `git branch -D add-antenna`. `git reset --hard` moves the branch you are on and throws away uncommitted changes, so run it only with a clean working tree.

## The commit message is wrong

Switch to `add-antenna` and replace the message of its newest commit:

```sh
git switch add-antenna
git commit --amend -m "Describe the antenna"
git switch main
```

## The commit holds more than antenna.md

`git add .` or `git commit -a` took another file along. On `add-antenna`, take the commit apart and commit only the right file:

```sh
git switch add-antenna
git reset 5a7f27b
git add antenna.md
git commit -m "Describe the antenna"
```

`git reset` without `--hard` keeps your files and only moves the branch. Put the other changes back with `git restore <file>`, then switch to `main`.

## You deleted the wrong branch

The delete message names the commit, for example `Deleted branch add-antenna (was 0b1397c).` Make the branch again at that commit:

```sh
git branch add-antenna 0b1397c
```
