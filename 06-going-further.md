# 6. Going further

## Tags and releases

```bash
git tag -a v1.0 -m "First release"
git push origin v1.0
git describe                         # the nearest tag to where you are
```

## Copy one commit to another branch

```bash
git switch release
git cherry-pick <commit>
```

## Tidy your commits before sharing

```bash
git rebase -i HEAD~3
```

An editor opens with your last three commits. Change the word in front of each one:

| Word | Result |
|---|---|
| `pick` | Keep it |
| `reword` | Change the message |
| `squash` | Join it to the commit above |
| `fixup` | Join it, and drop its message |
| `drop` | Remove it |

## Work on two branches at once

```bash
git worktree add ../hotfix main -b hotfix
git worktree list
git worktree remove ../hotfix
```

This gives you a second folder on another branch, so you don't need to stash.

## Large repositories

```bash
git clone --depth 1 <url>                # newest version only
git clone --filter=blob:none <url>       # full history, files downloaded when needed
git sparse-checkout set sql pipelines    # keep only these folders
```

Git is made for text. For big files, look at [Git LFS](https://git-lfs.com). Keep data in a data store.

## A repository inside a repository

```bash
git submodule add <url> libs/shared
git clone --recurse-submodules <url>
git submodule update --init --recursive
```

## Shortcuts

```bash
git config --global alias.st status
git config --global alias.lg "log --oneline --graph --all"
```

Now `git st` and `git lg` work.

## Run a check before every commit

Put a script called `pre-commit` in `.git/hooks`. If it fails, the commit stops. Hooks stay on your
computer, so use GitHub Actions or Azure Pipelines for checks the whole team needs.

## Line endings on Windows

Windows and Linux end lines differently. To keep the repository consistent, add a `.gitattributes` file:

```
* text=auto
*.sh text eol=lf
```
