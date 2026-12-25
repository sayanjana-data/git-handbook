# 4. Undo and recover

Find your situation first, then use the command next to it. Commands marked **loses work** can't bring back
changes you never committed.

| What happened | Command |
|---|---|
| I want to throw away changes to a file | `git restore <file>` **loses work** |
| I staged a file by mistake | `git restore --staged <file>` |
| The last commit message is wrong | `git commit --amend -m "New message"` |
| I forgot a file in the last commit | `git add <file>`, then `git commit --amend --no-edit` |
| Undo the last commit, keep the changes staged | `git reset --soft HEAD~1` |
| Undo the last commit, keep the changes in my files | `git reset HEAD~1` |
| Undo the last commit and delete the changes | `git reset --hard HEAD~1` **loses work** |
| Undo a commit I already pushed | `git revert <commit>` |
| Get an old version of one file | `git restore --source=<commit> <file>` |
| Delete files Git doesn't track | `git clean -n` to preview, `git clean -fd` to delete **loses work** |
| Stop a merge that went wrong | `git merge --abort` |
| I committed to `main` instead of a branch | See below |

Amend and reset rewrite history, so use them only on commits you haven't shared.

## Reset or revert?

- **Reset** moves your branch back, as if the commit never happened. Use it on your own unshared work.
- **Revert** adds a new commit that cancels an old one. It is safe on shared branches.

## I committed to main by mistake

If you haven't pushed yet:

```bash
git branch my-feature       # keep the commit on a new branch
git reset --hard HEAD~1     # move main back by one commit
git switch my-feature
```

Run `git status` first. `--hard` also deletes changes you haven't committed.

## I lost a commit or deleted a branch

Git remembers where you have been, usually for at least 30 days, on this computer only.

```bash
git reflog                      # find the commit
git branch rescued <commit>     # bring it back as a branch
```

This is why committing often keeps you safe: committed work is almost always recoverable.

## Put work aside for a moment

```bash
git stash push -m "half-done report"
git stash list
git stash pop                   # bring it back
```

Add `-u` to include new files that Git isn't tracking.

Next: [History and search](05-history-and-search.md)
