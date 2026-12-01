# Guided Practice: Create And Switch Branches

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`, and your Git identity is already set. Your home folder holds one repository, `orbit`, with three commits on the branch `main`. The newest commit is `29d95c7 Set the launch site`.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/orbit
```

## Things to try

1. List the branches with `git branch` and see where they point with `git log --oneline --decorate`.
2. Make the branch `add-cameras`, then read `.git/HEAD` with `cat .git/HEAD`.
3. Switch to `add-cameras`, commit a new file, and compare `git log --oneline --all` with `ls` on both branches.
4. Create and switch in one step with `git switch -c fix-crew`, change `crew.md`, and see the change travel with you when you switch.
5. Change `crew.md` differently on two branches and read the error that stops the switch.
6. Delete a branch with `git branch -d`, try it on an unmerged branch, and bring a deleted branch back with `git branch <name> <commit>`.

## Clean up

Delete practice branches with `git branch -D <name>` from `main`. The playground is removed when you finish the module.
