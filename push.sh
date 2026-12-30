#!/bin/bash

# Shell script that makes it easier to create semantic commits
# Generates messages in the format: :emoji: type: description

echo "Select the commit type:"
echo "1. feat: New feature ✨"
echo "2. fix: Bug fix 🐛"
echo "3. docs: Documentation 📚"
echo "4. test: Tests 🧪"
echo "5. build: Build ➕"
echo "6. perf: Performance ⚡"
echo "7. style: Code style 👌"
echo "8. refactor: Refactoring ♻️"
echo "9. chore: Chores 🔧"
echo "10. ci: Continuous integration 🧱"
echo "11. raw: RAW data 🗃️"
echo "12. cleanup: Code cleanup 🧹"
echo "13. remove: File removal 🗑️"
echo "14. init: Initial commit 🎉"
echo "15. revert: Revert changes 💥"
echo "16. security: Security 🔒"
echo ""


read -p "Enter the number of the commit type: " commit_type


case $commit_type in
  1) type="feat"; emoji=":sparkles:";;
  2) type="fix"; emoji=":bug:";;
  3) type="docs"; emoji=":books:";;
  4) type="test"; emoji=":test_tube:";;
  5) type="build"; emoji=":heavy_plus_sign:";;
  6) type="perf"; emoji=":zap:";;
  7) type="style"; emoji=":ok_hand:";;
  8) type="refactor"; emoji=":recycle:";;
  9) type="chore"; emoji=":wrench:";;
  10) type="ci"; emoji=":bricks:";;
  11) type="raw"; emoji=":card_file_box:";;
  12) type="cleanup"; emoji=":broom:";;
  13) type="remove"; emoji=":wastebasket:";;
  14) type="init"; emoji=":tada:";;
  15) type="revert"; emoji=":boom:";;
  16) type="security"; emoji=":lock:";;
  *) echo "Invalid commit type"; exit 1;;
esac


read -p "Enter the commit message: " message

if [ -z "${message// /}" ]; then
  echo "The commit message cannot be empty"
  exit 1
fi


commit_message="$emoji $type: $message"

if git commit -a -m "$commit_message"; then
  echo "Commit created successfully: $commit_message"
else
  echo "Could not create the commit"
  exit 1
fi
