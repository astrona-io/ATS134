# Switch Between Branches

A branch only helps once you work on it. To make commits on `add-cameras` instead of `main`, you move onto that branch first. Git calls this switching. When you switch, Git also changes the files in your project folder to match the branch.

This page switches between branches, makes a commit on a new branch, and shows what happens to changes you have not committed yet.

## Switch to a branch

`git switch` moves you onto another branch. In `~/orbit`, the branch `add-cameras` from the last page is waiting:

```sh
git switch add-cameras
```

```text
Switched to branch 'add-cameras'
```

`git branch` now puts the star on `add-cameras`, and `.git/HEAD` says `ref: refs/heads/add-cameras`. Create a file and commit it:

```sh
printf '# Cameras\n\n- wide-angle camera\n- infrared camera\n' > cameras.md
git add cameras.md
git commit -m "List the cameras"
```

```text
[add-cameras 9f9ffa3] List the cameras
 1 file changed, 4 insertions(+)
 create mode 100644 cameras.md
```

The first part of the output names the branch that got the commit. Your commit ID differs from `9f9ffa3`, because a commit ID depends on the time of the commit. Show every branch with `--all`:

```sh
git log --oneline --decorate --all
```

```text
9f9ffa3 (HEAD -> add-cameras) List the cameras
29d95c7 (main) Set the launch site
2b826b6 Add the crew roster
44db37c Add the mission brief
```

`add-cameras` moved forward to the new commit. `main` stayed where it was.

## Your files follow the branch

Switch back to `main` and list the files:

```sh
git switch main
ls
```

```text
crew.md
mission.md
```

`cameras.md` is gone from the folder. Nothing is lost: the file belongs to the commit on `add-cameras`, and `main` does not have that commit. When you switch, Git writes the files of the branch you switch to into your working tree, the files you see and edit. Switch to `add-cameras` again and the file is back.

## Create and switch in one step

Making a branch and then switching to it is so common that `git switch` does both with `-c` (for create):

```sh
git switch -c fix-crew
```

```text
Switched to a new branch 'fix-crew'
```

You started from `main`, so `fix-crew` starts at `main`'s commit too.

## Changes you have not committed

Add a crew member, but do not commit yet:

```sh
echo "- Mia Chen, scientist" >> crew.md
git status --short
```

```text
 M crew.md
```

Now switch to `main`:

```sh
git switch main
```

```text
Switched to branch 'main'
M	crew.md
```

The switch worked, and Git took your change along: the line `M crew.md` says the file is still modified. Uncommitted changes do not belong to any branch. They stay in your working tree while you switch, as long as the switch does not need to overwrite them. Go back and commit the change where it belongs:

```sh
git switch fix-crew
git commit -am "Add Mia to the crew"
```

```text
[fix-crew 338cc78] Add Mia to the crew
 1 file changed, 1 insertion(+)
```

The `-a` option stages every tracked file that you changed, so you can skip `git add` for them.

## When Git refuses to switch

Now `crew.md` is different on `fix-crew` and on `main`. Switch to `main`, change the file there, and try to switch back:

```sh
git switch main
echo "- Leo Park, doctor" >> crew.md
git switch fix-crew
```

```text
error: Your local changes to the following files would be overwritten by checkout:
	crew.md
Please commit your changes or stash them before you switch branches.
Aborting
```

To switch, Git would have to replace `crew.md` with the version from `fix-crew`, and your new line would be lost. So Git stops and changes nothing. You have three ways out: commit the change, put it aside with `git stash` (a later module shows how), or throw it away. Here the line was only a test, so throw it away with `git restore` and switch:

```sh
git restore crew.md
git switch fix-crew
```

```text
Switched to branch 'fix-crew'
```

## Go back to the last branch

`git switch -` (a single dash) goes back to the branch you were on before. Run it twice to jump back and forth:

```sh
git switch -
git switch -
```

```text
Switched to branch 'main'
Switched to branch 'fix-crew'
```

## The older command: git checkout

Many guides and older projects use `git checkout` instead. `git checkout fix-crew` switches to a branch, and `git checkout -b fix-crew` creates one and switches to it. The command still works, but it also does other jobs, such as throwing away file changes, so a typing mistake can cost you work. That is why Git added `git switch`, and this course uses it. When you see `checkout` in an error message, as above, read it as "switch".

> [!WARNING]
> **Common pitfalls**
> - Check which branch you are on before you commit: `git status` says it in its first line, and `git branch` marks it with a star.
> - Uncommitted changes travel with you when you switch. Commit them on the right branch before you switch, or they end up in a commit on the wrong one.
> - `git switch <name>` only moves to an existing branch. To make a new one, add `-c`. A wrong name gives `fatal: invalid reference`.
