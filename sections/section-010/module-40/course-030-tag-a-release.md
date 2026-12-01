# Tag A Release

The checklist and the landing legs are finished, and the team releases this state as version 1.0. Weeks later, someone reports a problem in "version 1.0". Which commit was that? A branch name does not help, because a branch moves with every commit. A tag is a name for one commit that stays where you put it.

This page creates both kinds of tags Git has, and lists, filters and deletes them.

## Lightweight tags

Switch to `main` and list the tags. There are none yet, so the command prints nothing:

```sh
git switch main
git tag
```

`git tag <name>` puts a tag on the commit you are on. The commands on this page start from `main` at `aa3adaa`, as in a fresh playground; if you made the oxygen fix on the first page, your `main` is one commit further, and the tags land there.

```sh
git tag v1.0
git tag
```

```text
v1.0
```

This is a lightweight tag: only a name that points to a commit, just like a branch that never moves. `git show` on the tag shows the commit and nothing else:

```sh
git show v1.0 --stat
```

```text
commit aa3adaa0b6df068d12e12f427e8c9d061db0f207
Author: Kai Okafor <kai@starfleet.example>
Date:   Fri Jun 26 10:00:00 2026 +0000

    Describe the landing legs

 legs.md | 3 +++
 1 file changed, 3 insertions(+)
```

## Annotated tags

`git tag -a` makes an annotated tag. It is an object of its own in the repository, with the name of the tagger, a date and a message. `-m` gives the message; without it, Git opens your editor:

```sh
git tag -a v1.1 -m "Release 1.1: legs described"
git show v1.1 --stat
```

```text
tag v1.1
Tagger: Lab Student <student@lab.example>
Date:   Wed Jul 1 12:00:00 2026 +0000

Release 1.1: legs described

commit aa3adaa0b6df068d12e12f427e8c9d061db0f207
Author: Kai Okafor <kai@starfleet.example>
Date:   Fri Jun 26 10:00:00 2026 +0000

    Describe the landing legs

 legs.md | 3 +++
 1 file changed, 3 insertions(+)
```

The output starts with the tag itself: who tagged, when, and why. The commit follows. Your tag date is today.

Use annotated tags for releases: they record who made the release and when, and many tools, such as `git describe`, look only at annotated tags by default. Lightweight tags suit private bookmarks, such as marking a commit you want to come back to.

| | Lightweight tag | Annotated tag |
|---|---|---|
| Create with | `git tag v1.0` | `git tag -a v1.1 -m "message"` |
| Stores | only the commit it points to | tagger, date, message and the commit |
| `git show` starts with | `commit ...` | `tag v1.1` and `Tagger:` |
| Use for | private bookmarks | releases |

## List and find tags

`git tag -n` adds a line of text to each tag: the message of an annotated tag, or the commit message for a lightweight one:

```sh
git tag -n
```

```text
v1.0            Describe the landing legs
v1.1            Release 1.1: legs described
```

`git log --decorate` shows tags next to the branches:

```sh
git log --oneline --decorate
```

```text
aa3adaa (HEAD -> main, tag: v1.1, tag: v1.0) Describe the landing legs
d6ee19c Add the landing checklist
```

## Tag an older commit

A tag goes on the commit you are on, unless you name another one at the end. Tag the first commit as a draft release:

```sh
git tag -a v0.9 -m "First draft" d6ee19c
git log --oneline --decorate
```

```text
aa3adaa (HEAD -> main, tag: v1.1, tag: v1.0) Describe the landing legs
d6ee19c (tag: v0.9) Add the landing checklist
```

`git tag -l` with a pattern lists only the matching tags. Quote the pattern, so the shell does not expand the `*`:

```sh
git tag -l "v1.*"
```

```text
v1.0
v1.1
```

## Tag names are unique, and tags do not move

A name can be used for only one tag:

```sh
git tag v1.0
```

```text
fatal: tag 'v1.0' already exists
```

To move a tag, delete it and create it again. `git tag -d` deletes a tag; the commit stays:

```sh
git tag -d v1.0
```

```text
Deleted tag 'v1.0' (was aa3adaa)
```

Moving a release tag that others have already seen causes confusion, so make a new version number instead, such as `v1.0.1`. A tag is also not a branch: you cannot switch to it and commit on it.

```sh
git switch v1.1
```

```text
fatal: a branch is expected, got tag 'v1.1'
hint: If you want to detach HEAD at the commit, try again with the --detach option.
```

To work from a tagged commit, make a branch there, for example `git switch -c fix-1.1 v1.1`.

Tags stay in your repository until you send them to a remote. The course on remote repositories shows how to push them.

> [!WARNING]
> **Common pitfalls**
> - `git tag v1.0` without `-a` or `-m` makes a lightweight tag. For a release, use `-a`.
> - A tag goes on the commit you are on. Switch to the right branch first, or name the commit at the end of the command.
> - Quote patterns such as `"v1.*"` in `git tag -l`.
