# Guided Practice: Resolve Merge Conflicts

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds one repository, `beacon`. You are on `main`, which points to `ba06efa Blink faster`. The branch `night-mode` changes the same lines of `settings.md` as `main`, so a merge of the two conflicts.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/beacon
```

## Things to try

1. Compare the branches with `git diff main night-mode`.
2. Run `git merge night-mode`, then read `git status` and the conflict markers in `settings.md`.
3. Stop the merge with `git merge --abort` and check that `settings.md` is back to how it was.
4. Merge again, resolve the conflict by hand in `nano`, mark it with `git add` and finish with `git commit`.
5. Undo the merge with `git reset --hard ORIG_HEAD`, merge once more and resolve it with `git mergetool`.

## Clean up

To start over, reset `main` with `git reset --hard ba06efa` and delete leftover `.orig` files with `rm -f *.orig`. The playground is removed when you finish the module.
