# Resolve A Settings Conflict — Solution

You solve this lab with `git merge`, one edit, `git add` and `git commit`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task; all three wait for the merge commit.

## Step 1: look at the starting state

```sh
cd ~/beacon-134-010-03-01
git log --oneline --graph --all --decorate
```

```text
* f6a80cb (HEAD -> main) Repeat the signal more often
* 168f6b6 Make the signal louder and higher
| * 66665fb (quiet-hours) Lower the volume for quiet hours
|/  
* e6ff8fb Add the signal settings
```

`main` changed the volume, the tone and the repeat line. `quiet-hours` changed the volume and the tone.

## Step 2: start the merge

```sh
git merge quiet-hours
```

```text
Auto-merging signals.md
CONFLICT (content): Merge conflict in signals.md
Automatic merge failed; fix conflicts and then commit the result.
```

```sh
git status
```

```text
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   signals.md

no changes added to commit (use "git add" and/or "git commit -a")
```

## Step 3: resolve the conflict (check `resolved-content`)

```sh
cat signals.md
```

```text
# Signal settings

<<<<<<< HEAD
Volume: 9
Tone: high
=======
Volume: 2
Tone: low
>>>>>>> quiet-hours

Repeat: every 5 seconds
```

The task takes the volume from `quiet-hours` and the tone from `main`, so neither side is right on its own. `Repeat: every 5 seconds` changed on `main` only and is already merged. Open the file with `nano signals.md`, keep `Volume: 2` and `Tone: high`, and delete the other two lines and all three marker lines. Then check the result with `git diff`:

```sh
git diff
```

```text
diff --cc signals.md
index 1b5330f,8b04431..0000000
--- a/signals.md
+++ b/signals.md
@@@ -1,6 -1,6 +1,6 @@@
  # Signal settings
  
- Volume: 9
+ Volume: 2
 -Tone: low
 +Tone: high
  
 -Repeat: every 10 seconds
 +Repeat: every 5 seconds
```

No marker lines are left. The volume line differs from `main` (first column), the tone and repeat lines differ from `quiet-hours` (second column).

## Step 4: finish the merge (checks `merge-commit` and `merge-finished`)

Mark the file as resolved and make the merge commit:

```sh
git add signals.md
git status
```

```text
On branch main
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
	modified:   signals.md

```

```sh
git commit --no-edit
```

```text
[main 059391e] Merge branch 'quiet-hours'
```

Your commit ID differs, because it depends on the time.

```sh
git log --oneline --graph --decorate
git status --short
```

```text
*   059391e (HEAD -> main) Merge branch 'quiet-hours'
|\  
| * 66665fb (quiet-hours) Lower the volume for quiet hours
* | f6a80cb Repeat the signal more often
* | 168f6b6 Make the signal louder and higher
|/  
* e6ff8fb Add the signal settings
```

`git status --short` prints nothing: the working tree is clean.

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - Keeping one whole side gives the wrong file: `main`'s side has `Volume: 9`, the `quiet-hours` side has `Tone: low`.
> - `git add` accepts a file that still holds markers. If `resolved-content` fails after the commit, the markers or a wrong line went into the merge commit.
> - `git mergetool` leaves `signals.md.orig`. Delete it, or `merge-finished` fails on the untracked file.
