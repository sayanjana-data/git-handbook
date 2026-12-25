# Practice exercises

Use a throwaway folder, so nothing can go wrong. On Windows, use **Git Bash**. In older PowerShell, `echo >`
writes a file type that Git treats as binary.

Try each one before you open the answer.

## 1. Your first commit

Create a repository, add a file and commit it.

<details><summary>Answer</summary>

```bash
git init practice
cd practice
echo "line one" > notes.md
git add notes.md
git commit -m "Add notes"
git log --oneline
```
</details>

## 2. Merge a branch

Create a branch, change the file there, and merge it into `main`.

<details><summary>Answer</summary>

```bash
git switch -c add-line
echo "line two" >> notes.md
git commit -am "Add line two"
git switch main
git merge add-line
git branch -d add-line
```
</details>

## 3. Create a conflict and fix it

Change the first line differently on two branches, then merge.

<details><summary>Answer</summary>

```bash
git switch -c blue
echo "blue" > colour.txt
git add colour.txt
git commit -m "Choose blue"
git switch main
echo "green" > colour.txt
git add colour.txt
git commit -m "Choose green"
git merge blue                # conflict
echo "green" > colour.txt     # your decision, with no marker lines
git add colour.txt
git commit -m "Merge blue, keep green"
```
</details>

## 4. Undo a shared commit

Cancel your last normal commit without rewriting history.

<details><summary>Answer</summary>

```bash
echo "mistake" >> notes.md
git commit -am "Add a mistake"
git revert --no-edit HEAD
```
</details>

## 5. Rescue a deleted branch

Delete a branch that has unmerged work, then get it back.

<details><summary>Answer</summary>

```bash
git switch -c important
echo "important" > work.txt
git add work.txt
git commit -m "Important work"
git switch main
git branch -D important
git reflog                    # find "Important work"
git branch important <commit>
```
</details>

## 6. Your first pull request

Improve one sentence in this handbook. Follow the steps in
[Contribute to open source](03-remotes-and-pull-requests.md#contribute-to-open-source).
