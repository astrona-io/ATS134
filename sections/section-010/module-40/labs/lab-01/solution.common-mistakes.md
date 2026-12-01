---
title: Common Mistakes
order: 2
summary: How to fix a commit on the wrong branch, a wrong tag or a lost stash in this lab.
---

# Common Mistakes

Each mistake below keeps one check red. The branch tips at the start are fixed: `main` is `6a38bc6` and `add-sensors` is `1dc2d09`.

## You committed the unfinished work on add-sensors

`work-restored` needs `add-sensors` at its starting commit with `sensors.md` changed but not committed. Take the commit back and keep its change in the working tree:

```sh
git switch add-sensors
git reset 1dc2d09
git status --short
```

```text
 M sensors.md
```

`git reset` without `--hard` moves the branch back and leaves your files as they are.

## The hotfix holds more than the typo

On `main`, undo the commit, keep only the fix and commit again. Delete the tag first if you already made it:

```sh
git switch main
git tag -d v1.0.1
git reset 6a38bc6
git restore legs.md
git commit -am "Fix the checklist typo"
git tag -a v1.0.1 -m "Hotfix release 1.0.1"
```

`legs.md` stands for any file other than `checklist.md` that `git status` lists after the reset; restore each one before the commit.

## The tag is wrong

A lightweight tag, a wrong message or a tag on the wrong commit all need the same fix: delete the tag and make it again on `main`:

```sh
git tag -d v1.0.1
git switch main
git tag -a v1.0.1 -m "Hotfix release 1.0.1"
```

## The stash is gone, but so is the change

If you dropped the stash instead of popping it, the `Dropped` message names the stash commit. On `add-sensors`, apply it with that ID:

```sh
git stash apply c29cd95
```

Use the ID from your own `Dropped` line.
