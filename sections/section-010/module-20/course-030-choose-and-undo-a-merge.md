# Choose And Undo A Merge

Whether a merge fast-forwards normally depends only on the history. Teams often want a fixed rule instead: some want every finished branch to show up as a merge commit, others want a merge to stop when it cannot fast-forward. This page shows both options, how to undo a merge you just made, and what happens when there is nothing left to merge.

## Forbid a merge commit: --ff-only

`--ff-only` merges only when a fast-forward is possible and stops otherwise. Before the merge of `add-power` on the last page, it would have stopped:

```sh
git merge --ff-only add-power
```

```text
hint: Diverging branches can't be fast-forwarded, you need to either:
hint: 
hint: 	git merge --no-ff
hint: 
hint: or:
hint: 
hint: 	git rebase
hint: 
hint: Disable this message with "git config advice.diverging false"
fatal: Not possible to fast-forward, aborting.
```

Nothing changed. Diverging means the two lines went apart. The hints name other ways forward; this course uses the merge commit.

## Always make a merge commit: --no-ff

`--no-ff` makes a merge commit even when Git could fast-forward. Start a small branch from `main`, commit on it and merge it back:

```sh
git switch -c add-tests
echo "Test the relay every month." > tests.md
git add tests.md
git commit -m "Add the test plan"
git switch main
git merge --no-ff add-tests -m "Merge the test plan"
```

```text
Merge made by the 'ort' strategy.
 tests.md | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tests.md
```

```sh
git log --oneline --graph --decorate -4
```

```text
*   d937a54 (HEAD -> main) Merge the test plan
|\  
| * 1475dc3 (add-tests) Add the test plan
|/  
*   312c0f1 Merge the power budget
|\  
| * 8ccc93b Add the power budget
```

`main` had nothing new, so a plain merge would have fast-forwarded. With `--no-ff` the branch stays visible as a bump in the history, and the merge commit records when it came in. `-4` limits the log to four commits.

## Undo a merge right after you made it

Before a merge moves a branch, Git writes the old position into `ORIG_HEAD`. To undo the merge you just made, move `main` back there:

```sh
git reset --hard ORIG_HEAD
```

```text
HEAD is now at 312c0f1 Merge the power budget
```

The merge commit is gone from `main`, and `add-tests` is untouched, so you can merge it again. `--hard` also resets the files in the working tree, so run it only when `git status` is clean. Other commands, such as `git reset` itself, also write `ORIG_HEAD`, so use it right after the merge. Once you have shared a merge with others, do not reset it.

Merge `add-tests` once more, this time without `--no-ff`, and it fast-forwards:

```sh
git merge add-tests
```

```text
Updating 312c0f1..1475dc3
Fast-forward
 tests.md | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tests.md
```

## Nothing to merge

Merging a branch that is already part of yours changes nothing:

```sh
git merge add-tests
```

```text
Already up to date.
```

## Which one to use

| Command | When the branch is ahead | When the lines went apart |
|---|---|---|
| `git merge` | fast-forward | merge commit |
| `git merge --no-ff` | merge commit | merge commit |
| `git merge --ff-only` | fast-forward | stops, changes nothing |

> [!WARNING]
> **Common pitfalls**
> - `git reset --hard` throws away uncommitted changes. Check `git status` before you run it.
> - `ORIG_HEAD` holds only the last position. Undo a merge right away, before other commands overwrite it.
> - `--ff-only` and `--no-ff` contradict each other. Use one at a time.
