#!/usr/bin/env bash
# Runs the main examples from this handbook in a temporary folder. Usage: bash test_commands.sh
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# Ignore this computer's own settings, so results are the same everywhere.
export GIT_CONFIG_GLOBAL="$work/config" GIT_CONFIG_NOSYSTEM=1 GIT_EDITOR=true
git config --global user.name Learner
git config --global user.email learner@example.com
git config --global init.defaultBranch main

check() { # check "description" "expected" "actual"
    if [ "$2" != "$3" ]; then echo "FAILED: $1 (expected '$2', got '$3')"; exit 1; fi
    echo "ok: $1"
}
commit() { echo "$1" >> "$2"; git add "$2"; git commit -qm "$1"; }

cd "$work"
git init -q practice; cd practice
commit "line one" notes.md
commit "line two" notes.md

echo ".env" > .gitignore; echo "x" > .env; git add .
check "gitignore hides .env" ".gitignore" "$(git diff --staged --name-only)"
git commit -qm "Ignore .env"

git switch -qc blue; commit blue colour.txt
git switch -q main; commit green colour.txt
git merge blue > /dev/null && exit 1
git merge --abort
check "merge --abort restores the file" "green" "$(cat colour.txt)"
git merge blue > /dev/null || true
git restore --theirs colour.txt
check "restore --theirs takes the other branch" "blue" "$(cat colour.txt)"
git restore --ours colour.txt
check "restore --ours takes this branch" "green" "$(cat colour.txt)"
git add colour.txt; git commit -qm "Merge blue"
git branch -qd blue

git init -q --bare ../remote.git
git remote add origin ../remote.git
git push -qu origin main
git clone -q ../remote.git ../friend
(cd ../friend; commit "from a friend" friend.txt; git push -q)
commit "from me" me.txt
git push -q 2> /dev/null && exit 1
git pull -q --rebase; git push -q
check "pull --rebase then push" "$(git rev-parse main)" "$(git rev-parse origin/main)"

git switch -qc feature; commit "feature work" feature.txt; git push -qu origin feature
git commit -q --amend -m "Better message"
git push -q --force-with-lease
check "force-with-lease after amend" "$(git rev-parse feature)" "$(git rev-parse origin/feature)"
check "two dots list new commits" "Better message" "$(git log --format=%s main..feature)"
git push -q origin --delete feature; git switch -q main

echo oops >> notes.md; git add notes.md; git restore --staged notes.md; git restore notes.md
check "restore discards a change" "" "$(git status --porcelain)"
commit "to undo" undo.txt; git reset -q --soft HEAD~1
check "soft reset keeps changes staged" "undo.txt" "$(git diff --staged --name-only)"
git commit -qm "to undo"; git revert --no-edit HEAD > /dev/null
check "revert removes the file" "no" "$([ -e undo.txt ] && echo yes || echo no)"

commit "on the wrong branch" wrong.txt
git branch my-feature; git reset -q --hard HEAD~1; git switch -q my-feature
check "commit moved to a branch" "yes" "$([ -e wrong.txt ] && echo yes || echo no)"
git switch -q main; git branch -qD my-feature
git branch rescued "$(git reflog --format='%h %gs' | grep 'on the wrong branch' | head -1 | cut -d' ' -f1)"
check "reflog rescues a deleted branch" "on the wrong branch" "$(git log -1 --format=%s rescued)"

echo wip >> notes.md; echo new > new.txt; git stash push -qu -m wip
check "stash -u leaves a clean folder" "" "$(git status --porcelain)"
git stash pop -q; git restore notes.md; git clean -fdq

git tag -a v1.0 -m First
check "describe finds the tag" "v1.0" "$(git describe)"
git cherry-pick rescued > /dev/null
check "cherry-pick copies a commit" "on the wrong branch" "$(git log -1 --format=%s)"
git worktree add -q ../hotfix main -b hotfix
check "worktree is on its branch" "hotfix" "$(git -C ../hotfix branch --show-current)"
git worktree remove ../hotfix
check "log -S finds the commit" "line two" "$(git log -S 'line two' --format=%s -- notes.md)"

for n in 1 2 3 4 5; do commit "step $n" steps.txt; done
git bisect start HEAD v1.0 > /dev/null
git bisect run bash -c '! grep -qs "step 3" steps.txt' > /dev/null
check "bisect finds the breaking commit" "step 3" "$(git log -1 --format=%s refs/bisect/bad)"
git bisect reset > /dev/null 2>&1

missing=""
for name in $(git help -a | awk '/^Main Porcelain/{on=1} /^Interacting with Others/{on=0} on && /^   /{print $1}'); do
    grep -qE "\`(git )?$name(\`| )" "$here/commands.md" || missing="$missing $name"
done
check "every main command is in commands.md" "" "$missing"
