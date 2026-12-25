# 3. Remotes and pull requests

A **remote** is a copy of the repository somewhere else, such as GitHub. The usual name is `origin`.

## Connect and share

```bash
git remote -v                        # which remotes do I have?
git remote add origin <url>          # connect one
git push -u origin main              # first push, remembers the link
git push                             # after that
```

## Get other people's work

| Command | What it does |
|---|---|
| `git fetch` | Downloads the changes and leaves your files alone |
| `git pull` | Fetches, then merges into your branch |
| `git pull --rebase` | Fetches, then replays your commits on top |
| `git pull --ff-only` | Updates only if no merge is needed |

After `git fetch`, see what is new with `git log --oneline HEAD..origin/main`.

## "Rejected, non-fast-forward"

Someone pushed before you. Bring in their work, then push again:

```bash
git pull --rebase
git push
```

After you rebase a branch you already pushed, use `git push --force-with-lease`. It refuses if the remote
has work you haven't seen. Avoid plain `--force`, because it overwrites that work.

## A pull request, step by step

A pull request asks others to review your branch before it joins `main`.

1. `git switch main` and `git pull`
2. `git switch -c fix-date-format`
3. Make the change, then `git add` and `git commit`
4. `git push -u origin fix-date-format`
5. Open the link Git prints, and say what you changed and why
6. For review comments, commit and push again. The pull request updates itself.
7. After the merge: `git switch main`, `git pull`, `git branch -d fix-date-format`

If the pull request was squash-merged, Git can't tell that the branch was merged. Check that your work is in
`main`, then use `-D`.

## Contribute to open source

You can't push to someone else's repository, so you work on your own copy, called a **fork**.

1. Read the project's `CONTRIBUTING` file.
2. Click **Fork** on GitHub, then clone your fork.
3. Connect the original project: `git remote add upstream <original-url>`
4. Work on a branch and push it to `origin`, which is your fork.
5. Open a pull request to the original project.

Keep your fork up to date:

```bash
git switch main
git fetch upstream
git merge upstream/main
git push
```

Good first contributions are documentation fixes and issues labelled `good first issue`.

## Clean up

```bash
git push origin --delete old-branch   # delete a branch on the remote
git fetch --prune                     # forget branches deleted on the remote
```

Next: [Undo and recover](04-undo-and-recover.md)
