# Stash Work And Tag Releases

Two everyday situations end this section. In the first, you are halfway through a change when an urgent fix comes in. Your work is not ready to commit, but it is in the way when you switch branches. In the second, a version is finished and released, and you want a fixed name for exactly that commit, so anyone can find it again.

`git stash` solves the first: it puts unfinished changes aside and gives them back later. A tag solves the second: it is a name for one commit that never moves.

## What you will learn

After this module, you can:

- put unfinished changes aside with `git stash push` and bring them back with `git stash pop`;
- list and inspect stashes with `git stash list` and `git stash show`, include untracked files with `-u`, and drop a stash;
- create a lightweight tag and an annotated tag, and tell them apart;
- list, filter and delete tags, and tag an older commit.

## How the module is laid out

**Stash Unfinished Work** puts changes aside for an urgent fix and brings them back. **Stash Details** covers new files, dropping and applying, and getting a dropped stash back. **Tag A Release** creates both kinds of tags and manages them. A graded lab follows the last part.

## Before you start

You need the earlier modules of this section: `git switch`, `git switch -c` and why Git refuses to switch when it would overwrite your changes. You also need `git diff` and `git commit -a`.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43. Your Git identity is already set. Your home folder holds the repository `lander`, with two commits on `main` and no stashes or tags yet.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
