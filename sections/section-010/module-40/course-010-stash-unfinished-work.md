# Stash Unfinished Work

You are working on radar notes for the `lander` project, on their own branch. Two files are half changed. Then a message comes in: the checklist on `main` needs a fix, now. Your radar work is not ready for a commit, and Git will not let you switch with it. This page puts the work aside, makes the fix and brings the work back.

## Set up the situation

Move into the repository, start the branch and commit the first radar notes:

```sh
cd ~/lander
git switch -c add-radar
printf '# Radar\n\nRange: 2 km\n' > radar.md
git add radar.md
git commit -m "Add the radar notes"
```

Now change two files without committing:

```sh
echo "Mode: landing" >> radar.md
echo "Weight: 120 kg" >> legs.md
git status --short
```

```text
 M legs.md
 M radar.md
```

## Git refuses to switch

```sh
git switch main
```

```text
error: Your local changes to the following files would be overwritten by checkout:
	radar.md
Please commit your changes or stash them before you switch branches.
Aborting
```

`radar.md` does not exist on `main`, so switching would remove the file and your new line with it. The message names the two ways out: commit or stash. A commit of half-done work would mix it into the history, so stash it.

## Put the work aside: git stash push

```sh
git stash push -m "radar work in progress"
```

```text
Saved working directory and index state On add-radar: radar work in progress
```

Git saved the changes of both files, staged and unstaged, and then reset them, so the working tree is clean:

```sh
git status --short
```

The command prints nothing. `-m` gives the stash a message, which helps when you have more than one. Plain `git stash` does the same as `git stash push` without a message.

![Diagram: the stash round trip in five steps: changes in the working tree, git stash push saves them and cleans the tree, switch and commit the fix, switch back, git stash pop restores the changes](images/stash-round-trip.svg)

## See what is in the stash

`git stash list` shows every stash, newest first:

```sh
git stash list
```

```text
stash@{0}: On add-radar: radar work in progress
```

`stash@{0}` is the name of the newest stash; an older one becomes `stash@{1}`, and so on. The line also names the branch you stashed on. `git stash show` lists the changed files, and `-p` shows the changes themselves:

```sh
git stash show
```

```text
 legs.md  | 1 +
 radar.md | 1 +
 2 files changed, 2 insertions(+)
```

```sh
git stash show -p
```

```text
diff --git a/legs.md b/legs.md
index 0841314..2c7c35c 100644
--- a/legs.md
+++ b/legs.md
@@ -1,3 +1,4 @@
 # Landing legs
 
 Count: 4
+Weight: 120 kg
diff --git a/radar.md b/radar.md
index 9a02330..c3f3e87 100644
--- a/radar.md
+++ b/radar.md
@@ -1,3 +1,4 @@
 # Radar
 
 Range: 2 km
+Mode: landing
```

## Make the urgent fix

The tree is clean, so the switch works. Make the fix on `main`:

```sh
git switch main
sed -i 's/Check the fuel./Check the fuel and the oxygen./' checklist.md
git commit -am "Check the oxygen too"
```

```text
Switched to branch 'main'
[main c5bce89] Check the oxygen too
 1 file changed, 1 insertion(+), 1 deletion(-)
```

`sed -i` changes the line in place; you can also edit the file in `nano`. Your commit ID differs, because it depends on the time.

## Bring the work back: git stash pop

Switch back to your branch and take the stash:

```sh
git switch add-radar
git stash pop
```

```text
Switched to branch 'add-radar'
On branch add-radar
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   legs.md
	modified:   radar.md

no changes added to commit (use "git add" and/or "git commit -a")
Dropped refs/stash@{0} (50c0653a954ba495695ced6b4fc6dce8f9a8722a)
```

`pop` applies the newest stash to your working tree and then removes it from the list, as the last line says. Your changes are back, and the stash list is empty:

```sh
git stash list
```

The command prints nothing.

> [!WARNING]
> **Common pitfalls**
> - A stash is not tied to a branch. `git stash pop` applies it to whichever branch you are on, so switch back first.
> - Plain `git stash push` leaves new, untracked files in place. The next page shows `-u`.
> - Stashes pile up when you forget them. Check `git stash list` now and then.
