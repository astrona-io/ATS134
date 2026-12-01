# Guided Practice: Stash Work And Tag Releases

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds one repository, `lander`, with two commits on `main`: `d6ee19c Add the landing checklist` and `aa3adaa Describe the landing legs`. There are no other branches, no stashes and no tags.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/lander
```

## Things to try

1. Start a branch, change two files without committing, and try to switch to `main`.
2. Put the changes aside with `git stash push -m "<message>"`, then read `git stash list` and `git stash show -p`.
3. Switch to `main`, commit a fix, switch back and restore the work with `git stash pop`.
4. Create a new file, stash, and see that the untracked file stays; then try `git stash push -u`.
5. Make the lightweight tag `v1.0` and the annotated tag `v1.1`, and compare them with `git show`.
6. List tags with `git tag -n` and `git tag -l "v1.*"`, tag an older commit, and delete a tag with `git tag -d`.

## Clean up

Drop stashes with `git stash drop` and delete tags with `git tag -d <name>`. The playground is removed when you finish the module.
