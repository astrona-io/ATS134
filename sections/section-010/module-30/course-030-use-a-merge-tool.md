# Use A Merge Tool

Editing markers by hand works well for a short block. In a long file with many conflicts, it helps to see the versions side by side. `git mergetool` opens each conflicted file in a merge tool, a program that shows the versions next to each other and lets you build the result. This page uses `vimdiff`, which runs in the terminal.

## Undo the merge and start again

If you finished the merge on the last page, undo it, so you have the same conflict again:

```sh
git reset --hard ORIG_HEAD
git merge night-mode
```

```text
HEAD is now at ba06efa Blink faster
```

```text
Auto-merging settings.md
CONFLICT (content): Merge conflict in settings.md
Automatic merge failed; fix conflicts and then commit the result.
```

## Choose a tool

`git mergetool --tool-help` lists the tools Git knows, and which of them are installed on this computer. Many need a graphical desktop, such as Meld or KDiff3; your playground has only a terminal. Choose `vimdiff` once, in your global settings:

```sh
git config --global merge.tool vimdiff
```

The command prints nothing. On your own computer, pick the tool you like; graphical editors such as Visual Studio Code can also act as a merge tool.

## Run the merge tool

```sh
git mergetool
```

```text
Merging:
settings.md

Normal merge conflict for 'settings.md':
  {local}: modified file
  {remote}: modified file
```

Git names each conflicted file and opens it in the tool. `{local}` is your side, the branch you are on; `{remote}` is the branch you are merging. `vimdiff` then shows four panes. The top row holds three read-only versions: `LOCAL` (your side), `BASE` (the commit both branches started from) and `REMOTE` (the other side). The large pane at the bottom is `MERGED`, the file itself, with the same conflict markers as before.

Edit the bottom pane until it reads:

```text
# Beacon settings

Brightness: 30%
Colour: red

Blink: every second
```

In Vim, move with the arrow keys, press `i` to type and `Esc` to stop typing, and `dd` deletes a whole line. Type `:wqa` and press Enter to save and close every pane. When the tool closes, Git marks the file as resolved for you, so no `git add` is needed:

```sh
git status --short
```

```text
M  settings.md
?? settings.md.orig
```

`M ` in the first column means the resolved file is staged. Finish the merge as before:

```sh
git commit --no-edit
```

```text
[main 45c0dd8] Merge branch 'night-mode'
```

## The .orig backup files

`settings.md.orig` is a backup that `git mergetool` keeps: the file with its conflict markers, as it was before the tool opened. It is untracked, so it does not go into the commit, but it clutters your folder. Delete it, and stop Git from making new ones:

```sh
rm settings.md.orig
git config --global mergetool.keepBackup false
```

> [!WARNING]
> **Common pitfalls**
> - `git mergetool` only helps while a merge is in progress and has conflicts. Run `git merge` first.
> - If you close the tool without saving, Git asks whether the merge was successful. Answer `n` and the file stays unresolved.
> - Do not commit the `.orig` files. Delete them, or set `mergetool.keepBackup` to `false`.
