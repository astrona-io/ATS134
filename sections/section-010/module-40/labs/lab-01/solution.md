# Ship A Hotfix Mid-Feature — Solution

You solve this lab with `git stash`, one commit, `git tag -a` and `git stash pop`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

```sh
cd ~/lander-134-010-04-01
git log --oneline --decorate --all
git diff
```

```text
1dc2d09 (HEAD -> add-sensors) Add the sensor list
6a38bc6 (tag: v1.0.0, main) Describe the landing legs
a929f48 Add the landing checklist
```

```text
diff --git a/sensors.md b/sensors.md
index d34e82e..56b4d90 100644
--- a/sensors.md
+++ b/sensors.md
@@ -1,3 +1,4 @@
 # Sensors
 
 - altimeter
+- radar
```

The line `- radar` is the unfinished change. It must survive the hotfix without being committed.

## Step 2: stash the unfinished change

```sh
git stash push -m "sensor work"
git stash list
```

```text
Saved working directory and index state On add-sensors: sensor work
```

```text
stash@{0}: On add-sensors: sensor work
```

The working tree is clean now.

## Step 3: fix the typo on main (check `hotfix-commit`)

```sh
git switch main
cat checklist.md
```

```text
Switched to branch 'main'
```

```text
# Landing checklist

1. Chek the fuel.
2. Lower the legs.
```

Correct the word with `nano checklist.md`, or with `sed`:

```sh
sed -i 's/Chek the fuel/Check the fuel/' checklist.md
git diff
```

```text
diff --git a/checklist.md b/checklist.md
index 6751243..a360e70 100644
--- a/checklist.md
+++ b/checklist.md
@@ -1,4 +1,4 @@
 # Landing checklist
 
-1. Chek the fuel.
+1. Check the fuel.
 2. Lower the legs.
```

```sh
git commit -am "Fix the checklist typo"
```

```text
[main e31634e] Fix the checklist typo
 1 file changed, 1 insertion(+), 1 deletion(-)
```

Your commit ID differs, because it depends on the time.

## Step 4: tag the release (check `release-tag`)

You are on `main` at the fix, so the tag goes on the fix:

```sh
git tag -a v1.0.1 -m "Hotfix release 1.0.1"
git tag -n
```

```text
v1.0.0          Describe the landing legs
v1.0.1          Hotfix release 1.0.1
```

`v1.0.0` shows its commit message, because it is a lightweight tag. `v1.0.1` shows its own message, because it is annotated. Check it:

```sh
git show v1.0.1 --stat
```

```text
tag v1.0.1
Tagger: Lab Student <student@lab.example>
Date:   Wed Jul 1 12:00:00 2026 +0000

Hotfix release 1.0.1

commit e31634ebaccebf169f956aa8a5fd69ce23102c16
Author: Lab Student <student@lab.example>
Date:   Wed Jul 1 12:00:00 2026 +0000

    Fix the checklist typo

 checklist.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

## Step 5: restore the unfinished work (check `work-restored`)

```sh
git switch add-sensors
git stash pop
```

```text
Switched to branch 'add-sensors'
On branch add-sensors
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   sensors.md

no changes added to commit (use "git add" and/or "git commit -a")
Dropped refs/stash@{0} (c29cd95ea7955f795301810c28dc2adc1f4e2ae3)
```

```sh
git stash list
git status --short
```

```text
 M sensors.md
```

The stash list is empty and the change is back, not committed.

## Step 6: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

## Common pitfalls

> [!WARNING]
> - `git tag v1.0.1` without `-a` makes a lightweight tag, and `release-tag` fails. Delete it with `git tag -d v1.0.1` and make it again with `-a`.
> - Tagging before you switch to `main` puts the tag on `add-sensors`. Delete it and tag again on `main`.
> - `git stash apply` restores the work but keeps the stash. Run `git stash drop` afterwards, or use `pop`.
