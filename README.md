# Git handbook

![Commands tested](https://github.com/sayanjana-data/git-handbook/actions/workflows/test.yml/badge.svg)

Git explained in plain English: what each command does, when to use it, and how to undo it.

## Where do I start?

| I want to... | Go to |
|---|---|
| Learn Git from zero | [1. Basics](01-basics.md), then follow the numbers |
| Look up a command | [Command reference](commands.md) |
| Fix a mistake | [4. Undo and recover](04-undo-and-recover.md) |
| Practise | [Practice exercises](practice.md) |

## Lessons

1. [Basics](01-basics.md): set up, save your work, see what changed
2. [Branches and merging](02-branches-and-merging.md): work safely, combine work, fix conflicts
3. [Remotes and pull requests](03-remotes-and-pull-requests.md): share work, contribute to open source
4. [Undo and recover](04-undo-and-recover.md): fix almost any mistake
5. [History and search](05-history-and-search.md): find who, when and why
6. [Going further](06-going-further.md): tags, stash, rebase, worktrees, large repositories

## The one picture to remember

A change moves through four places. Most Git commands move it one step.

```mermaid
flowchart LR
    A[Your files] -->|git add| B[Staging area]
    B -->|git commit| C[Local repository]
    C -->|git push| D[Remote, such as GitHub]
    D -->|git pull| A
```

## The ten commands you will use every day

| Command | What it does |
|---|---|
| `git status` | Shows where you are and what changed |
| `git diff` | Shows the exact lines you changed |
| `git add <file>` | Chooses what goes in the next commit |
| `git commit -m "message"` | Saves the chosen changes |
| `git log --oneline` | Lists past commits |
| `git switch <branch>` | Moves to another branch |
| `git switch -c <branch>` | Creates a branch and moves to it |
| `git pull` | Brings in other people's work |
| `git push` | Sends your commits to the remote |
| `git restore <file>` | Throws away your unsaved change to a file |

Using Azure DevOps at work? See the
[Azure DevOps Git handbook](https://github.com/sayanjana-data/azure-devops-git-handbook).

I wrote this with the help of an AI tutor (Claude) while learning Git. [test_commands.sh](test_commands.sh)
runs the main examples on every change. If something is wrong or unclear, please open an issue.
