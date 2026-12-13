#!/usr/bin/env bash
# QuickBite – SEPM CCA: the 12 Git exercises from "SEPM_CCA_GIT_Details", run in order.
# Run in Git Bash (Windows) or a terminal:  bash git_lab_commands.sh
# It works in a new practice folder, so your real quickbite-cca-se repo is not touched.
set -e
git config --global user.name  >/dev/null || git config --global user.name  "Your Name"
git config --global user.email >/dev/null || git config --global user.email "you@bmsit.in"

rm -rf git-practice && mkdir git-practice && cd git-practice
git init --bare remote-quickbite.git >/dev/null            # stands in for the GitHub repo

echo "== 1. Init, add, commit"
mkdir quickbite && cd quickbite
git init -b master
echo "# QuickBite – Online Food Ordering System" > README.md
git add README.md
git commit -m "Add README with project title"

echo "== 2. Create feature-branch, switch to master, merge"
git branch feature-branch
git checkout feature-branch
echo "coupon rules: code, expiry, min order" > coupons.txt
git add coupons.txt && git commit -m "Add coupon validation rules"
git checkout master
git merge feature-branch

echo "== 3. Stash, switch branch, apply stash"
echo "Draft: payment flow notes" >> README.md
git stash
git checkout feature-branch
git stash apply            # (git stash pop also removes it from the stash list)
git checkout -- README.md && git checkout master

echo "== 4. Clone a remote repository"
git remote add origin ../remote-quickbite.git
git push -u origin master feature-branch
cd .. && git clone remote-quickbite.git quickbite-clone && cd quickbite

echo "== 5. Fetch and rebase onto the updated remote branch"
( cd ../quickbite-clone && echo "menu page" > menu.txt && git add menu.txt \
  && git commit -m "Add menu page" && git push origin master )
git fetch origin
git rebase origin/master

echo "== 6. Merge feature-branch into master with a custom message"
git checkout feature-branch
echo "coupon expiry check" >> coupons.txt && git commit -am "Check coupon expiry date"
git checkout master
git merge --no-ff feature-branch -m "Merge feature-branch: coupon validation (Increment 2)"

echo "== 7. Lightweight tag v1.0"
git tag v1.0 HEAD
git tag

echo "== 8. Cherry-pick a range of commits from source-branch"
git checkout -b source-branch
echo "a" > status.txt && git add status.txt && git commit -m "Add order status field"
echo "b" >> status.txt && git commit -am "Add Preparing and Out-for-delivery states"
START=$(git rev-parse HEAD~1); END=$(git rev-parse HEAD)
git checkout master
git cherry-pick "$START^..$END"

echo "== 9. View one commit's author, date and message"
git show --stat "$END"

echo "== 10. Commits by an author between two dates"
git log --author="JohnDoe" --since="2023-01-01" --until="2023-12-31"
git log --author="$(git config user.name)" --since="2026-01-01" --until="2026-12-31" --oneline

echo "== 11. Last five commits"
git log -5 --oneline

echo "== 12. Undo the changes of one commit (abc123 in the question)"
git revert --no-edit HEAD      # replace HEAD with the real commit ID, e.g. git revert abc123
git log -3 --oneline
echo "All 12 exercises done."
