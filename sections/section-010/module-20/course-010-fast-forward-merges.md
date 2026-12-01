# Fast-Forward Merges

The docking steps for the `relay` project were written on the branch `add-docking`. The work is finished and should now be part of `main`. This page merges it, and shows why Git needed no new commit to do so.

## Look before you merge

Move into the repository and draw the history of every branch:

```sh
cd ~/relay
git log --oneline --graph --all --decorate
```

```text
* 8ccc93b (add-power) Add the power budget
| * d7d4ddf (add-docking) Add the clamp check
| * 3293590 Add the docking steps
|/  
* 85e7256 (HEAD -> main) List the antennas
* d1e1288 Add the relay plan
```

`--graph` draws each line of history at the left edge, newest at the top. Both branches start at `85e7256`, where `main` still is. `add-docking` has two commits on top of `main`, and `add-power` has one.

## Merge into the branch you are on

`git merge <branch>` takes the work of `<branch>` into the branch you are on. You are on `main`, so this merges the docking work into `main`:

```sh
git merge add-docking
```

```text
Updating 85e7256..d7d4ddf
Fast-forward
 docking.md | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 docking.md
```

Always check which branch you are on before you merge. The branch you name is the one that is read; the branch you are on is the one that changes.

## What a fast-forward is

Draw the history again:

```sh
git log --oneline --graph --all --decorate
```

```text
* 8ccc93b (add-power) Add the power budget
| * d7d4ddf (HEAD -> main, add-docking) Add the clamp check
| * 3293590 Add the docking steps
|/  
* 85e7256 List the antennas
* d1e1288 Add the relay plan
```

There is no new commit. `main` simply moved forward from `85e7256` to `d7d4ddf`, the commit `add-docking` points to. The first line of the merge output said so: `Updating 85e7256..d7d4ddf`.

Git can do this because `main` had no commits of its own since `add-docking` started. Every commit of `main` was already in the history of `add-docking`, so the docking line is just a longer version of the main line. Moving the name is enough. This is called a fast-forward.

![Diagram: on the left, main moves forward along a straight line to the tip of the branch; on the right, two lines that went apart are joined by a new merge commit M](images/fast-forward-and-merge-commit.svg)

The left half of the drawing shows this case. The right half shows the other case, which the next page covers.

## Clean up the merged branch

`add-docking` and `main` now point to the same commit, so the branch is fully merged and `-d` deletes it:

```sh
git branch -d add-docking
```

```text
Deleted branch add-docking (was d7d4ddf).
```

> [!WARNING]
> **Common pitfalls**
> - `git merge` changes the branch you are on. Run `git switch main` first when you want to merge into `main`.
> - A fast-forward leaves no trace in the history: afterwards you cannot see that the commits came from a branch.
> - Without `--all`, `git log` hides the branches you are not on.
