# Guided Practice: Merge Branches

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds one repository, `relay`. You are on `main`, which points to `85e7256 List the antennas`. The branch `add-docking` has two commits on top of `main`, and the branch `add-power` has one commit of its own, also made on top of `85e7256`.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/relay
```

## Things to try

1. Draw the history with `git log --oneline --graph --all`.
2. Merge `add-docking` and read the word `Fast-forward` in the output.
3. Try `git merge --ff-only add-power` and read why it refuses.
4. Merge `add-power` with a message of your own and look at the merge commit with `git show --stat HEAD`.
5. Compare `git log --oneline` with `git log --oneline --first-parent`.
6. Undo the merge with `git reset --hard ORIG_HEAD`, then merge again with `--no-ff`.

## Clean up

To start over, reset `main` to the starting commit with `git reset --hard 85e7256`. The branches `add-docking` and `add-power` stay where they were. The playground is removed when you finish the module.
