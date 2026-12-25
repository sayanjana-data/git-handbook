# 2. Branches and merging

A branch is a separate line of work. You can try something without touching `main`.

## Work on a branch

```bash
git switch -c add-sales-load   # create and move to it
git branch                     # list branches, * marks yours
git switch main                # go back
git switch -                   # jump to the previous branch
git branch -m new-name         # rename the branch you are on
git branch -d add-sales-load   # delete it after merging
```

`-d` refuses if the work isn't merged. `-D` deletes anyway.

You will see `git checkout` in older guides. It does the jobs of both `git switch` and `git restore`.

## Merge

```bash
git switch main
git merge add-sales-load
```

| Result | When it happens |
|---|---|
| Fast-forward | `main` hasn't changed, so Git just moves it forward |
| Merge commit | Both branches changed, so Git adds a commit that joins them |

- `git merge --no-ff <branch>` always makes a merge commit.
- `git merge --squash <branch>` stages all the work as one change. You then run `git commit`.

## Fix a conflict

A conflict means both branches changed the same lines, and Git needs you to choose.

```
<<<<<<< HEAD
SELECT * FROM sales
=======
SELECT id, amount FROM sales
>>>>>>> add-sales-load
```

1. Run `git status` to see which files are in conflict.
2. Edit each file. Keep what is right and delete the three marker lines.
3. Run `git add <file>` for each one.
4. Run `git commit`.

Changed your mind? `git merge --abort` puts everything back.

To take one side for a whole file during a merge:

```bash
git restore --ours notes.md     # the branch you are on
git restore --theirs notes.md   # the branch you are merging in
```

## Merge or rebase?

**Merge** keeps history as it happened. **Rebase** replays your commits on top of the latest `main`, which
gives a straight line.

```bash
git switch add-sales-load
git rebase main
```

If a conflict appears, fix the file, run `git add <file>`, then `git rebase --continue`.
`git rebase --abort` stops and goes back.

**The rule:** rebase only commits that nobody else is using. Rebase makes new commits, so rewriting shared
work breaks it for everyone else.

Next: [Remotes and pull requests](03-remotes-and-pull-requests.md)
