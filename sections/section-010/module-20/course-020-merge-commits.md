# Merge Commits

The power budget on `add-power` was written at the same time as the docking steps. Now `main` holds the docking commits, and `add-power` does not. The two lines of history have gone apart. A fast-forward is no longer possible, so Git joins the lines with a new commit.

## Two lines that went apart

```sh
git log --oneline --graph --all --decorate
```

```text
* 8ccc93b (add-power) Add the power budget
| * d7d4ddf (HEAD -> main) Add the clamp check
| * 3293590 Add the docking steps
|/  
* 85e7256 List the antennas
* d1e1288 Add the relay plan
```

`main` has two commits that `add-power` lacks, and `add-power` has one that `main` lacks. Moving the name `main` to `8ccc93b` would drop the docking commits from `main`, so Git cannot fast-forward.

## Make the merge commit

Merge as before. Without a message, Git opens your editor with a ready-made message such as `Merge branch 'add-power'`; save and close it to finish. `-m` gives the message on the command line instead:

```sh
git merge add-power -m "Merge the power budget"
```

```text
Merge made by the 'ort' strategy.
 power.md | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 power.md
```

`ort` is the name of the method Git uses to combine the two versions; you do not need to choose it. Draw the history:

```sh
git log --oneline --graph --decorate
```

```text
*   312c0f1 (HEAD -> main) Merge the power budget
|\  
| * 8ccc93b (add-power) Add the power budget
* | d7d4ddf Add the clamp check
* | 3293590 Add the docking steps
|/  
* 85e7256 List the antennas
* d1e1288 Add the relay plan
```

The new commit `312c0f1` is a merge commit. Your ID differs, because it depends on the time. The graph shows the two lines joining in it. Git found the commit both branches started from, `85e7256`, compared each branch with it, and combined the two sets of changes: the new `power.md` from one side and the new `docking.md` from the other.

## Two parents

A normal commit has one parent. A merge commit has two:

```sh
git show --stat HEAD
```

```text
commit 312c0f16634245209103055d9f9e139d406ec2ae
Merge: d7d4ddf 8ccc93b
Author: Lab Student <student@lab.example>
Date:   Wed Jul 1 12:00:00 2026 +0000

    Merge the power budget

 power.md | 3 +++
 1 file changed, 3 insertions(+)
```

The `Merge:` line lists the parents. The first, `d7d4ddf`, is where `main` was; the second, `8ccc93b`, is the branch you merged. Because Git keeps them in this order, you can follow only the first parents to see the main line as it was, one merge per step:

```sh
git log --oneline --first-parent
```

```text
312c0f1 (HEAD -> main) Merge the power budget
d7d4ddf Add the clamp check
3293590 Add the docking steps
85e7256 List the antennas
d1e1288 Add the relay plan
```

The power commit `8ccc93b` is missing here. It came in through the merge, on the second parent.

The branch is merged, so delete it:

```sh
git branch -d add-power
```

```text
Deleted branch add-power (was 8ccc93b).
```

> [!WARNING]
> **Common pitfalls**
> - If Git opens an editor during a merge, it waits for the message. Save and close the editor to finish; in `nano`, press Ctrl+O, Enter, then Ctrl+X.
> - The parents have an order: the first is the branch you were on, the second the branch you merged.
> - A merge commit only appears when both branches have new commits. When only one side moved, Git fast-forwards unless you ask otherwise.
