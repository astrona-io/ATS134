# Branches And Merging

Until now, every commit in your repositories went onto one line of history, one after the other. That works while you make one change at a time. Real work is rarely like that: a new feature takes days, an urgent fix comes in halfway through, and a colleague changes the same file. This section shows how Git keeps those lines of work apart and how it brings them back together.

The section starts with branches. A branch is a name for a line of work. You learn to create a branch, move between branches with `git switch`, and delete a branch you no longer need. You also see how cheap a branch is: Git makes one in a moment, because a branch is only a name for one commit.

Next, you merge. Merging takes the work of one branch into another. When nothing else happened in the meantime, Git only moves the branch name forward, which is called a fast-forward. When both branches have new commits, Git makes a merge commit that joins them.

Then you meet merge conflicts. A conflict happens when both branches change the same lines, and Git cannot know which version you want. You learn to read the conflict markers Git writes into the file, to resolve the conflict by hand or with a merge tool, and to stop a merge with `git merge --abort`.

Last, two everyday helpers. `git stash` puts unfinished changes aside, so you can switch to another branch for an urgent fix and pick the changes up again later. A tag gives one commit a fixed name such as `v1.0`, so a release is easy to find again.

## What you will learn

When you finish this section, you will be able to:

- Explain what a branch and `HEAD` are, and list, create, switch and delete branches with `git branch`, `git switch` and `git switch -c`.
- Merge a branch, and tell a fast-forward merge from a merge commit in `git log --graph`.
- Read conflict markers, resolve a conflict by hand or with `git mergetool`, and stop a merge with `git merge --abort`.
- Save, list and restore unfinished work with `git stash push`, `git stash list` and `git stash pop`.
- Create lightweight and annotated tags, and tell them apart.
