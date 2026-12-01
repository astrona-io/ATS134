---
title: Undo A Wrong Merge
order: 2
summary: How to go back to the starting state when a merge went the wrong way, and try again.
---

# Undo A Wrong Merge

A wrong merge is easy to undo here, because nothing has been shared. The branches stay where they were; only `main` moves. As long as you have not deleted the branches, put `main` back on its starting commit `20487dd` and merge again:

```sh
git switch main
git reset --hard 20487dd
git log --oneline --graph --all --decorate
```

```text
HEAD is now at 20487dd List the frequencies
```

```text
* f94a4ca (add-contacts) Add the ground contacts
| * 7c0d897 (add-schedule) Add the pass schedule
|/  
* 20487dd (HEAD -> main) List the frequencies
* ed46cf4 Add the relay notes
```

Right after a single wrong merge, `git reset --hard ORIG_HEAD` does the same for that one merge. `--hard` throws away uncommitted changes, so check `git status` first.

## Fix only the message

When the merge commit is right but its message is wrong, replace the message of the newest commit:

```sh
git commit --amend -m "Merge the contact list"
```

The commit keeps both parents; only the message changes.

## You deleted a branch too early

The delete message names the commit, for example `Deleted branch add-contacts (was f94a4ca).` Make the branch again at that commit with `git branch add-contacts f94a4ca`. The branch tips in this lab are fixed, so the IDs above are also the ones in your lab.
