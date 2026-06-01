#!/bin/bash
# quick-git.sh - Quick git operations

case "$1" in
  save)
    if [ -z "$2" ]; then
      echo "❌ Message required: ./quick-git.sh save 'message'"
      exit 1
    fi
    git add -A
    git commit -m "$2"
    git push
    echo "✅ Changes saved and pushed"
    ;;
  undo)
    git reset --soft HEAD~1
    echo "✅ Last commit undone (changes preserved)"
    ;;
  branch)
    if [ -z "$2" ]; then
      echo "❌ Branch name required: ./quick-git.sh branch FeatureName"
      exit 1
    fi
    git checkout -b "$2"
    echo "✅ Branch '$2' created and switched"
    ;;
  status)
    git status --short
    ;;
  *)
    echo "🔧 Quick Git - Fast Git Operations"
    echo ""
    echo "Usage:"
    echo "  ./quick-git.sh save 'message'  - Save and push"
    echo "  ./quick-git.sh undo            - Undo last commit"
    echo "  ./quick-git.sh branch <name>   - Create branch"
    echo "  ./quick-git.sh status          - Show status"
    ;;
esac
