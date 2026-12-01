# Summary

A merge conflicts when both branches changed the same or neighbouring lines of a file since the commit they both started from. Git combines everything else and stops: `git merge` prints `CONFLICT (content)` and `Automatic merge failed`, and `git status` lists the file under `Unmerged paths` as `both modified` (`UU` in the short form). No merge commit exists yet.

In the file, the conflict sits between markers. The lines after `<<<<<<< HEAD` are your side, the branch you are on. `=======` separates the sides. The lines up to `>>>>>>> <branch>` are the side of the branch you are merging. Lines outside the markers are already merged.

To resolve a conflict, edit the file to the content you want and delete the markers, mark it with `git add`, and finish with `git commit`. `git merge --abort` stops the merge at any point before the commit and puts the branch and the files back. `git mergetool` opens each conflicted file in the tool set in `merge.tool`, such as `vimdiff`, and stages the file when the tool closes; it keeps `.orig` backups unless `mergetool.keepBackup` is `false`.

Key facts to remember:

- `git add` does not check for markers. Look for `<<<<<<<` before you add a file.
- `{local}` and `LOCAL` mean your side; `{remote}` and `REMOTE` mean the branch you are merging; `BASE` is the commit both started from.
- After the merge commit, `git reset --hard ORIG_HEAD` still undoes the merge.

<!-- astrona:playground:destroy -->
