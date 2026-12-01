# When A Merge Conflicts

The `beacon` project keeps its light settings in `settings.md`. On the branch `night-mode`, a colleague dimmed the beacon and made it red. On `main`, someone raised the brightness and made it blink faster. Now `night-mode` should be merged into `main`.

## Compare the branches first

Move into the repository and draw the history:

```sh
cd ~/beacon
git log --oneline --graph --all --decorate
```

```text
* ba06efa (HEAD -> main) Blink faster
* 8223f74 Raise the brightness
| * 2f53e74 (night-mode) Dim the beacon at night
|/  
* 6b1c3f2 Add the beacon settings
```

The lines went apart, so this merge makes a merge commit. `git diff` with two branch names shows how the files differ between them:

```sh
git diff main night-mode
```

```text
diff --git a/settings.md b/settings.md
index 9269c6c..9fd493e 100644
--- a/settings.md
+++ b/settings.md
@@ -1,6 +1,6 @@
 # Beacon settings
 
-Brightness: 100%
-Colour: white
+Brightness: 30%
+Colour: red
 
-Blink: every second
+Blink: every 2 seconds
```

The two branches differ in three lines. That alone does not mean a conflict. What matters is which branch changed which line since the commit both started from, `6b1c3f2`. There, the file read `Brightness: 80%`, `Colour: white` and `Blink: every 2 seconds`.

- `main` changed the brightness and the blink line.
- `night-mode` changed the brightness and the colour.

The blink line changed on one side only, so Git takes that change. The brightness changed on both sides, and the colour line sits right next to it. Git treats changes to the same or neighbouring lines as one block, so this block conflicts.

## Run into the conflict

```sh
git merge night-mode
```

```text
Auto-merging settings.md
CONFLICT (content): Merge conflict in settings.md
Automatic merge failed; fix conflicts and then commit the result.
```

Git combined what it could and stopped. There is no merge commit yet: the merge is in progress, waiting for you. `git status` says so:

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
	both modified:   settings.md

no changes added to commit (use "git add" and/or "git commit -a")
```

`both modified` means both branches changed the file in ways Git could not combine. In the short form, the same file shows as `UU settings.md`, for "unmerged".

## Read the conflict markers

Git wrote both versions into the file:

```sh
cat settings.md
```

```text
# Beacon settings

<<<<<<< HEAD
Brightness: 100%
Colour: white
=======
Brightness: 30%
Colour: red
>>>>>>> night-mode

Blink: every second
```

![Diagram: the conflicted settings.md with the HEAD side between <<<<<<< and =======, the night-mode side between ======= and >>>>>>>, and the cleanly merged blink line outside the markers](images/conflict-markers.svg)

- `<<<<<<< HEAD` starts the conflict. The lines after it are your side: the branch you are on, `main`.
- `=======` separates the two sides.
- The lines after it, up to `>>>>>>> night-mode`, are the other side: the branch you are merging.

Everything outside the markers is already merged. The line `Blink: every second` is the change from `main`, taken without a conflict. Only the block between the markers needs your decision.

> [!WARNING]
> **Common pitfalls**
> - A conflict leaves the merge half done. Until you finish or abort it, `git status` keeps saying `You have unmerged paths`.
> - `HEAD` in the markers is the branch you are on, not the branch you named in `git merge`.
> - A file with markers is not valid content. Never commit it with the markers still in it.
