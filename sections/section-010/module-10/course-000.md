# Create And Switch Branches

So far, all your commits went onto one line of history. That is fine for small, quick changes. A bigger change, such as a new feature, takes several commits, and until it is finished it should not get in the way of the work that already runs. A branch gives that change its own line of history.

This module explains what a branch really is, and shows how to create branches, move between them and delete them again.

## What you will learn

After this module, you can:

- explain what a branch and `HEAD` are;
- list branches with `git branch` and create one with `git branch <name>`;
- move between branches with `git switch`, and create and switch in one step with `git switch -c`;
- delete a branch with `git branch -d`, and get a deleted branch back.

## How the module is laid out

**What A Branch Is** shows that a branch is only a name for one commit, and what `HEAD` means. **Switch Between Branches** moves between branches, makes commits on a new branch and shows what happens to your files and to unfinished changes. **Delete A Branch** removes branches safely and shows how to undo a delete. A graded lab follows the last part.

## Before you start

You need the commands from the earlier courses: `git status`, `git add`, `git commit` and `git log --oneline`. A commit ID is the short code, such as `29d95c7`, that `git log --oneline` prints in front of each commit.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `orbit` with three commits on the branch `main`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
