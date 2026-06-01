#!/bin/bash
# quick-git.sh - Hızlı git işlemleri

case "$1" in
  save)
    if [ -z "$2" ]; then
      echo "❌ Mesaj gerekli: ./quick-git.sh save 'mesaj'"
      exit 1
    fi
    git add -A
    git commit -m "$2"
    git push
    echo "✅ Değişiklikler kaydedildi ve push edildi"
    ;;
  undo)
    git reset --soft HEAD~1
    echo "✅ Son commit geri alındı (değişiklikler korundu)"
    ;;
  branch)
    if [ -z "$2" ]; then
      echo "❌ Branch adı gerekli: ./quick-git.sh branch FeatureName"
      exit 1
    fi
    git checkout -b "$2"
    echo "✅ '$2' branch oluşturuldu ve geçildi"
    ;;
  status)
    git status --short
    ;;
  *)
    echo "🔧 Quick Git - Hızlı Git İşlemleri"
    echo ""
    echo "Kullanım:"
    echo "  ./quick-git.sh save 'mesaj'  - Kaydet ve push et"
    echo "  ./quick-git.sh undo          - Son commit'i geri al"
    echo "  ./quick-git.sh branch <ad>   - Branch oluştur"
    echo "  ./quick-git.sh status        - Durum göster"
    ;;
esac
