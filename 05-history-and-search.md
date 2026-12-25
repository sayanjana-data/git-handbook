# 5. History and search

## Read the history

```bash
git log --oneline --graph --all      # the whole picture
git log -5                           # last five commits
git log --since="2 weeks ago"
git log --author="Sayan"
git log -- pipeline.py               # commits that touched one file
git log -p -- pipeline.py            # with the changes
git show <commit>                    # one commit in full
```

## Name a commit

| Name | Means |
|---|---|
| `HEAD` | Where you are now |
| `HEAD~1` | One commit before |
| `main` | The newest commit on `main` |
| `a1b2c3d` | A commit by its short id |
| `v1.0` | A tagged commit |

## Compare

```bash
git diff main..my-branch             # everything that differs
git diff main...my-branch            # only what my-branch added
git log --oneline main..my-branch    # commits not in main yet
git diff --stat HEAD~3               # a summary by file
```

## Find things

| Question | Command |
|---|---|
| Where is this text now? | `git grep "customer_id"` |
| When was this text added or removed? | `git log -S "customer_id"` |
| Which commit messages mention it? | `git log --grep="customer"` |
| Who last changed each line? | `git blame <file>` |
| Who contributed the most commits? | `git shortlog -sn HEAD` |

Use `git blame` to find the reason for a change, not someone to blame.

## Find the commit that broke something

`git bisect` checks the middle of the history again and again, so 1,000 commits take about 10 checks.

```bash
git bisect start
git bisect bad                  # the current version is broken
git bisect good v1.0            # this version worked
# test, then answer "git bisect good" or "git bisect bad" until Git names the commit
git bisect reset                # go back to where you were
```

If a script can do the test, let it answer: `git bisect run python -m unittest`.

Next: [Going further](06-going-further.md)
