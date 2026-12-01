# Welcome To The Course

Welcome, and thank you for joining. This course answers the questions that come up as soon as more than one change is in progress: how do I work on something new without breaking what works, how do I bring finished work back, what do I do when two changes touch the same line, and how do I put unfinished work aside for an urgent fix? You run every command yourself on a practice machine, and you see the real output of each one.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who are new to Git. You do not need to be a programmer. You should already know how to make a repository, stage files with `git add`, make commits with `git commit` and read the history with `git log --oneline`. The earlier courses of the Git Fundamentals track teach all of that. The course explains every new term the first time it appears.

## What you will be able to do

When you finish this course, you will be able to:

- Explain what a branch and `HEAD` are, and create, list, switch and delete branches with `git branch` and `git switch`.
- Merge a branch, and tell a fast-forward merge from a merge commit.
- Resolve a merge conflict by hand or with a merge tool, and stop a merge with `git merge --abort`.
- Put unfinished work aside with `git stash` and get it back again.
- Mark a release with a lightweight or an annotated tag.

## Words you will see

A few words come back on almost every page. The course uses the real Git terms, because these are the words you meet in Git's output, in its help pages and in other people's projects.

- **Repository:** a project folder whose history Git records. The history lives in a hidden folder called `.git`.
- **Commit:** a saved snapshot of the files in a repository, with a message, an author and a date.
- **Branch:** a name for a line of work. It points to the newest commit of that line.
- **Working tree:** the files you see and edit in the project folder.

Each module defines the other terms it needs when they first appear.

## The examples

The examples use a few small, made-up projects with short names: `orbit`, `relay`, `beacon` and `lander`. The people who make commits in the examples have made-up names too, such as Nova Reyes and Kai Okafor. The names have no technical meaning. They are just easy to tell apart in a command or in Git's output.

In a lab, the project folder gets a number at the end, for example `orbit-134-010-01-01`, so that each lab has its own folder.

## How the course is laid out

The course has one section with a short introduction and a few modules. Each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Each module comes with a playground. A playground is a private, ungraded practice machine that runs on your computer. It is a small Linux virtual machine (a complete computer simulated by a program on your real computer) with Git already installed and an example repository ready. You use it to follow the hands-on steps in the parts. Labs run in their own separate machine, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how Git handles it, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Allow about 15 minutes per part, including the hands-on steps.

The example repositories are built with fixed dates, so their commit IDs match the pages. Commits you make yourself get other IDs, because each ID depends on the time of the commit. The pages say where this happens.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because the labs check exactly these details.

When you reach a lab, try to solve the task on your own first. The task says what you start with, what to do and how you know you are done. The platform checks your work when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.
