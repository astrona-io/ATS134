---
title: With A Merge Tool
order: 2
summary: Resolve the same conflict with git mergetool and vimdiff instead of editing the markers by hand.
---

# With A Merge Tool

This way gives the same result as the main solution, but shows the versions side by side. Start the merge as in Step 2 of the main solution, then choose the tool and open it:

```sh
git config --global merge.tool vimdiff
git mergetool
```

```text
Merging:
signals.md

Normal merge conflict for 'signals.md':
  {local}: modified file
  {remote}: modified file
```

The top row shows `LOCAL` (`main`), `BASE` (the commit both started from) and `REMOTE` (`quiet-hours`). Edit the bottom pane, `MERGED`, until it reads:

```text
# Signal settings

Volume: 2
Tone: high

Repeat: every 5 seconds
```

Press `i` to type and `Esc` to stop, delete a line with `dd`, then type `:wqa` and press Enter. Git stages the resolved file for you. Remove the backup it left, then finish:

```sh
rm signals.md.orig
git commit --no-edit
git status --short
```

`git status --short` must print nothing. To skip the backup next time, run `git config --global mergetool.keepBackup false` before `git mergetool`.

## Start over

If the file went wrong before you committed, stop the merge and begin again:

```sh
git merge --abort
```

If you already committed a wrong result, undo the merge commit with `git reset --hard ORIG_HEAD`, then merge again. The branch tips in this lab are fixed, so `main` returns to `f6a80cb`.
