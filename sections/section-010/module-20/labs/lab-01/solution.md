# Merge Two Finished Branches — Solution

You solve this lab with two `git merge` commands and one `git branch -d`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Move into the repository and draw every branch:

```sh
cd ~/relay-134-010-02-01
git log --oneline --graph --all --decorate
```

```text
* f94a4ca (add-contacts) Add the ground contacts
| * 7c0d897 (add-schedule) Add the pass schedule
|/  
* 20487dd (HEAD -> main) List the frequencies
* ed46cf4 Add the relay notes
```

Both branches start at `20487dd`, where `main` is. Neither has been merged yet, so `main` has no commits of its own since either branch started.

## Step 2: fast-forward main to add-schedule (check `fast-forward`)

You are on `main`, so merge the first branch:

```sh
git merge add-schedule
```

```text
Updating 20487dd..7c0d897
Fast-forward
 schedule.md | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 schedule.md
```

The word `Fast-forward` confirms it: `main` moved to `7c0d897` and no commit was made.

## Step 3: merge add-contacts with a merge commit (check `merge-commit`)

Now `main` has a commit, `7c0d897`, that `add-contacts` lacks. The lines have gone apart, so the merge makes a merge commit. `-m` sets its message:

```sh
git merge add-contacts -m "Merge the contact list"
```

```text
Merge made by the 'ort' strategy.
 contacts.md | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 contacts.md
```

```sh
git log --oneline --graph --all --decorate
```

```text
*   96479c5 (HEAD -> main) Merge the contact list
|\  
| * f94a4ca (add-contacts) Add the ground contacts
* | 7c0d897 (add-schedule) Add the pass schedule
|/  
* 20487dd List the frequencies
* ed46cf4 Add the relay notes
```

The first parent of the merge commit is `7c0d897`, the second is `f94a4ca`. Your merge commit ID differs, because it depends on the time.

## Step 4: delete both branches (check `branches-deleted`)

Both branches are part of `main` now:

```sh
git branch --merged
```

```text
  add-contacts
  add-schedule
* main
```

`git branch -d` takes several names at once:

```sh
git branch -d add-schedule add-contacts
```

```text
Deleted branch add-schedule (was 7c0d897).
Deleted branch add-contacts (was f94a4ca).
```

```sh
git status
```

```text
On branch main
nothing to commit, working tree clean
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - Merging `add-contacts` first turns the order around: then `add-contacts` fast-forwards and `add-schedule` gets the merge commit, and both `fast-forward` and `merge-commit` fail.
> - `git merge --no-ff add-schedule` makes a merge commit where a fast-forward is required.
> - Without `-m`, Git opens the editor with the message `Merge branch 'add-contacts'`. Change it to `Merge the contact list` before you save, or the `merge-commit` check fails.
