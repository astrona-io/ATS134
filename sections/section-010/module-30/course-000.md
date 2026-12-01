# Resolve Merge Conflicts

Most merges finish on their own: Git combines the changes of both branches line by line. Sometimes both branches changed the same lines in different ways. Git cannot know which version you want, so it stops and asks you. This is a merge conflict.

A conflict is not an error and nothing is broken. This module shows how to recognise a conflict, read the markers Git writes into the file, resolve it by hand or with a merge tool, and stop the merge when you want to start over.

## What you will learn

After this module, you can:

- explain when a merge conflicts and recognise it in the output of `git merge` and `git status`;
- read the conflict markers `<<<<<<<`, `=======` and `>>>>>>>` and tell which side is which;
- resolve a conflict by hand, mark it with `git add` and finish the merge with `git commit`;
- stop a merge with `git merge --abort`, and resolve a conflict with `git mergetool`.

## How the module is laid out

**When A Merge Conflicts** runs into a conflict and reads it. **Resolve Or Abort** resolves it by hand and shows how to back out. **Use A Merge Tool** resolves the same conflict with `git mergetool`. A graded lab follows the last part.

## Before you start

You need the previous module: `git merge`, fast-forwards and merge commits. You also need to edit a file in the terminal; the examples use `nano`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `beacon`, where `main` and the branch `night-mode` change the same lines of `settings.md`.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
