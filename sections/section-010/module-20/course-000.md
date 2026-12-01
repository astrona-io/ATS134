# Merge Branches

A branch keeps work apart while it is in progress. When the work is done, it has to come back to `main`. Merging does that: it takes the commits of one branch into another.

This module shows the two ways a merge can end, a fast-forward and a merge commit, how to tell them apart in the history, and how to choose and undo a merge.

## What you will learn

After this module, you can:

- merge a branch into the branch you are on with `git merge`;
- explain when Git can fast-forward and when it makes a merge commit;
- read both results in `git log --oneline --graph`;
- force or forbid a fast-forward with `--no-ff` and `--ff-only`, and undo a merge right after you made it.

## How the module is laid out

**Fast-Forward Merges** merges a branch that is simply ahead of `main`. **Merge Commits** merges a branch that went its own way, and looks inside the commit that joins the two lines. **Choose And Undo A Merge** shows the options that control the result and how to go back. A graded lab follows the last part.

## Before you start

You need the previous module: `git branch`, `git switch` and `git branch -d`. You also need `git log --oneline`. In this module, `--graph` is added to it, which draws the lines of history at the left edge.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `relay`, with `main` and two finished branches, `add-docking` and `add-power`, ready to merge.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
