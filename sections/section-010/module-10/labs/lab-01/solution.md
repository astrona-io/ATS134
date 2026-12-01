# Work On A Feature Branch — Solution

You solve this lab with `git switch -c`, one commit, `git switch` and `git branch -d`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Move into the repository and list the branches with their newest commits:

```sh
cd ~/orbit-134-010-01-01
git branch -v
```

```text
* main       5a7f27b Set the survey date
  old-sketch 0cc44e2 Add the survey plan
```

You are on `main`. The whole history shows where both branches point:

```sh
git log --oneline --decorate --all
```

```text
5a7f27b (HEAD -> main) Set the survey date
2751caa Add the crew list
0cc44e2 (old-sketch) Add the survey plan
```

`old-sketch` points to the first commit, which is also part of `main`.

## Step 2: create the feature branch and commit (check `feature-branch`)

Create `add-antenna` and switch to it in one step:

```sh
git switch -c add-antenna
```

```text
Switched to a new branch 'add-antenna'
```

Write the file, stage it and commit it:

```sh
printf '# Antenna\n\nType: dish\n' > antenna.md
git add antenna.md
git commit -m "Describe the antenna"
```

```text
[add-antenna 0b1397c] Describe the antenna
 1 file changed, 3 insertions(+)
 create mode 100644 antenna.md
```

The output names `add-antenna`, so the commit went to the right branch. Your commit ID differs, because it depends on the time.

## Step 3: switch back to main (check `back-on-main`)

```sh
git switch main
```

```text
Switched to branch 'main'
```

`antenna.md` is gone from the folder: it belongs to `add-antenna` only. `main` still points to `5a7f27b`.

## Step 4: delete the old branch (check `old-branch-deleted`)

Check that `old-sketch` holds nothing that `main` lacks:

```sh
git branch --merged
```

```text
* main
  old-sketch
```

It is merged, so the safe `-d` deletes it:

```sh
git branch -d old-sketch
```

```text
Deleted branch old-sketch (was 0cc44e2).
```

The commit `0cc44e2` stays in the history of `main`. Check the result:

```sh
git log --oneline --decorate --all --graph
git status
```

```text
* 0b1397c (add-antenna) Describe the antenna
* 5a7f27b (HEAD -> main) Set the survey date
* 2751caa Add the crew list
* 0cc44e2 Add the survey plan
```

```text
On branch main
nothing to commit, working tree clean
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git branch add-antenna` makes the branch but leaves you on `main`. A commit made then lands on `main`, and `back-on-main` fails because `main` moved.
> - Commit only `antenna.md`. A second commit, or a commit that also changes another file, fails `feature-branch`.
> - `git branch -d` refuses to delete the branch you are on. Switch to `main` before you delete anything.
