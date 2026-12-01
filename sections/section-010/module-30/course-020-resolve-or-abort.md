# Resolve Or Abort

You now have a merge in progress and a file with conflict markers. There are two ways forward: decide what the file should say and finish the merge, or stop the merge and go back to where you were. This page shows both, starting with the way back.

## Stop the merge: git merge --abort

`git merge --abort` ends the merge and puts the branch and the files back as they were before `git merge`:

```sh
git merge --abort
git status --short
cat settings.md
```

```text
# Beacon settings

Brightness: 100%
Colour: white

Blink: every second
```

`git status --short` printed nothing, so the working tree is clean, and the file has no markers. Use `--abort` when you started the merge too early, picked the wrong branch, or want to talk to the colleague first. Commit or put aside your own changes before a merge, so the abort has a clean state to go back to.

## Resolve by hand

Start the merge again:

```sh
git merge night-mode
```

```text
Auto-merging settings.md
CONFLICT (content): Merge conflict in settings.md
Automatic merge failed; fix conflicts and then commit the result.
```

To resolve a conflict, you edit the file until it holds the content you want, and delete all three marker lines. You can keep one side, the other, or write something new from both. Here the team agrees: at night the beacon is dim and red, and it keeps the faster blink from `main`. Open the file with `nano settings.md` and make it read:

```text
# Beacon settings

Brightness: 30%
Colour: red

Blink: every second
```

Before you mark the file as resolved, check it. During a merge, `git diff` compares the file with both sides at once:

```sh
git diff
```

```text
diff --cc settings.md
index 9269c6c,9fd493e..0000000
--- a/settings.md
+++ b/settings.md
@@@ -1,6 -1,6 +1,6 @@@
  # Beacon settings
  
- Brightness: 100%
- Colour: white
+ Brightness: 30%
+ Colour: red
  
 -Blink: every 2 seconds
 +Blink: every second
```

This is a combined diff, with two columns of signs. The first column compares your file with `main`, the second with `night-mode`. A sign in the first column marks a line where your file differs from `main`: you dropped `Brightness: 100%` and `Colour: white` and wrote the lines from `night-mode` instead. A sign in the second column marks a line where your file differs from `night-mode`: you dropped its `Blink: every 2 seconds` and kept the line from `main`. Most of all, check that no `<<<<<<<`, `=======` or `>>>>>>>` lines are left.

## Mark the conflict as resolved

`git add` tells Git that the file is resolved:

```sh
git add settings.md
git status
```

```text
On branch main
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
	modified:   settings.md

```

Git does not look for markers itself. `git add` accepts the file as it is, so check it before you add it.

## Finish the merge

`git commit` makes the merge commit. Git has prepared the message `Merge branch 'night-mode'`; `--no-edit` takes it without opening the editor:

```sh
git commit --no-edit
```

```text
[main 45c0dd8] Merge branch 'night-mode'
```

```sh
git log --oneline --graph --decorate
```

```text
*   45c0dd8 (HEAD -> main) Merge branch 'night-mode'
|\  
| * 2f53e74 (night-mode) Dim the beacon at night
* | ba06efa Blink faster
* | 8223f74 Raise the brightness
|/  
* 6b1c3f2 Add the beacon settings
```

The result is an ordinary merge commit with two parents. Your ID differs, because it depends on the time. The only difference from a merge without a conflict is that you chose part of the content. Right after the commit, `git reset --hard ORIG_HEAD` still undoes the whole merge, as in the last module.

## The steps in order

1. `git merge <branch>` stops with `CONFLICT`.
2. `git status` lists the files under `Unmerged paths`.
3. Edit each file: keep the content you want, delete the markers.
4. `git add <file>` for each resolved file.
5. `git commit` to make the merge commit, or `git merge --abort` at any point before it to go back.

> [!WARNING]
> **Common pitfalls**
> - `git add` accepts a file that still has markers. Search for `<<<<<<<` before you add, for example with `grep -n '<<<<<<<' settings.md`.
> - Resolve and add every file in `Unmerged paths`. Git refuses to commit while one is left.
> - A file can hold several conflict blocks. Resolve each one.
