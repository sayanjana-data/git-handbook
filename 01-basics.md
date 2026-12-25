# 1. Basics

Git keeps a history of your project. Each saved point is a **commit**. You can go back to any commit.

## Set up once

```bash
git --version
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
```

Every commit shows this name and email. On GitHub you can use the private address from
**Settings > Emails** instead of your real one.

Check your settings with `git config --list --show-origin`. Leave out `--global` to change one project only.

## Start a project

```bash
git init my-project        # start a new one
git clone <url>            # or copy an existing one
```

## Save your work

```bash
git status                 # what changed?
git diff                   # which lines?
git add notes.md           # choose one file
git add .                  # or everything in this folder
git diff --staged          # check what you are about to save
git commit -m "Add notes on joins"
```

**Why two steps?** `git add` lets you pick only the changes that belong together. Small commits with one
purpose are easier to review and to undo.

`git add -p` goes through your changes piece by piece and asks about each one.

## Write a good commit message

Finish this sentence: "If applied, this commit will..."

| Weak | Better |
|---|---|
| `update` | `Add retry when the API times out` |
| `fix bug` | `Fix duplicate rows in daily sales load` |

## Keep files out of Git

Create a file called `.gitignore`:

```
.env
*.log
data/
__pycache__/
```

It only affects files Git isn't tracking yet. To stop tracking a file but keep it on your computer:

```bash
git rm --cached .env
```

**Never commit passwords or keys.** Deleting one in a later commit doesn't remove it from history. If it
happens, change the password or key first, then clean the history.

## Move and delete files

```bash
git mv old.sql new.sql
git rm unused.sql
```

Next: [Branches and merging](02-branches-and-merging.md)
