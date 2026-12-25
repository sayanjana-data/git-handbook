# Command reference

Every main Git command, grouped by what you want to do. For full details, run `git help <command>`.

**How often:** ★★★ daily, ★★ sometimes, ★ rarely.

## Start and set up

| Command | What it does | Example | Use |
|---|---|---|---|
| `git init` | Starts a repository | `git init my-project` | ★★ |
| `git clone` | Copies a repository | `git clone <url>` | ★★ |
| `git config` | Reads or changes settings | `git config --global user.name "Name"` | ★★ |
| `git version` | Shows your Git version | `git version` | ★ |
| `git help` | Opens the manual | `git help rebase` | ★★ |

## Save work

| Command | What it does | Example | Use |
|---|---|---|---|
| `git status` | Shows what changed | `git status -s` | ★★★ |
| `git diff` | Shows changed lines | `git diff --staged` | ★★★ |
| `git add` | Stages changes | `git add -p` | ★★★ |
| `git commit` | Saves staged changes | `git commit -m "Add load"` | ★★★ |
| `git mv` | Moves or renames a file | `git mv a.sql b.sql` | ★★ |
| `git rm` | Deletes a file or stops tracking it | `git rm --cached .env` | ★★ |
| `git stash` | Puts changes aside | `git stash push -m "wip"` | ★★ |

## Branch and combine

| Command | What it does | Example | Use |
|---|---|---|---|
| `git switch` | Changes branch | `git switch -c feature` | ★★★ |
| `git branch` | Lists, renames or deletes branches | `git branch -d feature` | ★★★ |
| `git merge` | Joins another branch into yours | `git merge feature` | ★★★ |
| `git rebase` | Replays your commits on another base | `git rebase main` | ★★ |
| `git cherry-pick` | Copies one commit here | `git cherry-pick <commit>` | ★★ |
| `git checkout` | Older command for switch and restore | `git checkout main` | ★★ |
| `git rerere` | Remembers how you fixed a conflict and reuses it | `git config rerere.enabled true` | ★ |
| `git mergetool` | Opens a tool to fix conflicts | `git mergetool` | ★ |
| `git worktree` | Opens another branch in its own folder | `git worktree add ../fix fix` | ★ |

## Share

| Command | What it does | Example | Use |
|---|---|---|---|
| `git pull` | Downloads and joins remote work | `git pull --rebase` | ★★★ |
| `git push` | Uploads your commits | `git push -u origin feature` | ★★★ |
| `git fetch` | Downloads only | `git fetch --prune` | ★★★ |
| `git remote` | Manages connections | `git remote -v` | ★★ |
| `git submodule` | Uses a repository inside another | `git submodule update --init` | ★ |

## Undo

| Command | What it does | Example | Use |
|---|---|---|---|
| `git restore` | Discards or unstages changes | `git restore --staged a.sql` | ★★★ |
| `git revert` | Cancels a commit with a new one | `git revert <commit>` | ★★ |
| `git reset` | Moves the branch back | `git reset --soft HEAD~1` | ★★ |
| `git reflog` | Shows where you have been | `git reflog` | ★★ |
| `git clean` | Deletes untracked files | `git clean -n` | ★ |

## Look and search

| Command | What it does | Example | Use |
|---|---|---|---|
| `git log` | Lists commits | `git log --oneline --graph` | ★★★ |
| `git show` | Shows one commit or tag | `git show HEAD` | ★★ |
| `git blame` | Shows who last changed each line | `git blame a.sql` | ★★ |
| `git grep` | Searches tracked files | `git grep "sales"` | ★★ |
| `git bisect` | Finds the commit that broke something | `git bisect start` | ★ |
| `git shortlog` | Groups commits by author | `git shortlog -sn HEAD` | ★ |
| `git describe` | Names a commit from the nearest tag | `git describe --tags` | ★ |
| `git show-branch` | Compares the commits on several branches | `git show-branch main feature` | ★ |
| `git whatchanged` | Older form of log; use log | `git log --raw` | ★ |
| `git range-diff` | Compares two versions of a branch | `git range-diff main old new` | ★ |
| `git difftool` | Shows changes in another tool | `git difftool` | ★ |
| `git annotate` | Same job as blame; use blame | `git annotate a.sql` | ★ |

## Release and package

| Command | What it does | Example | Use |
|---|---|---|---|
| `git tag` | Marks a version | `git tag -a v1.0 -m "First"` | ★★ |
| `git verify-tag` | Checks a signed tag | `git verify-tag v1.0` | ★ |
| `git verify-commit` | Checks a signed commit | `git verify-commit HEAD` | ★ |
| `git archive` | Packs the files without history | `git archive -o v1.zip v1.0` | ★ |
| `git bundle` | Packs the history into one file | `git bundle create repo.bundle --all` | ★ |
| `git notes` | Adds a note to a commit | `git notes add -m "Checked"` | ★ |
| `git format-patch` | Saves commits as patch files | `git format-patch -1` | ★ |
| `git am` | Applies patch files as commits | `git am 0001-fix.patch` | ★ |

## Large repositories

| Command | What it does | Use |
|---|---|---|
| `git sparse-checkout` | Keeps only some folders on your computer | ★ |
| `git backfill` | Downloads the files a partial clone skipped | ★ |
| `scalar` | Sets Git up for very large repositories | ★ |
| `git maintenance` | Runs clean-up tasks in the background | ★ |
| `git survey` | Measures repository size; deprecated | ★ |

## Graphical tools

| Command | What it opens | Use |
|---|---|---|
| `git gui` | A window for making commits | ★ |
| `git citool` | The same window for one commit | ★ |
| `gitk` | A window for browsing history | ★ |
| `git instaweb` | Your repository as a web page, using `gitweb` | ★ |

## Repair and internals

You will rarely need these. Git runs many of them for you.

| Command | What it does |
|---|---|
| `git merge-tree` | Tries a merge without touching your files |
| `git gc` | Cleans up and compresses the repository |
| `git fsck` | Checks the repository for damage |
| `git count-objects` | Shows how much space Git uses |
| `git prune` | Deletes objects nothing points to; `git gc` does this for you |
| `git repack` | Repacks stored objects |
| `git pack-refs` | Packs branch and tag names |
| `git refs` | Works directly with stored branch and tag names |
| `git replace` | Swaps one object for another |
| `git filter-branch` | Rewrites history; Git itself recommends `git filter-repo` instead |
| `git history` | Rewrites history more simply; still experimental |
| `git fast-export`, `git fast-import` | Move history between systems |
| `git bugreport`, `git diagnose` | Collect details for reporting a Git bug |

Some commands are new, so an older Git may not have them. Check yours with `git help -a`, which also lists
the low-level commands that Git uses internally.
