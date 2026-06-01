# 🔧 DevTools

Günlük geliştirme işlerini kolaylaştıran yararlı script ve araç koleksiyonu.

## 📦 Araçlar

### 🔄 quick-git.sh
Hızlı git işlemleri için tek satırlık komutlar.

```bash
# Tüm değişiklikleri commit et
./scripts/quick-git.sh save "mesaj"

# Son commit'i geri al
./scripts/quick-git.sh undo

# Branch oluştur ve geç
./scripts/quick-git.sh branch FeatureName
```

### 📁 project-init.sh
Yeni proje için dizin yapısı oluşturur.

```bash
# React projesi oluştur
./scripts/project-init.sh react my-app

# Node.js API oluştur
./scripts/project-init.sh nodejs my-api

# Python projesi oluştur
./scripts/project-init.sh python my-script
```

### 🔍 find-large.sh
Büyük dosyaları bulur (disk temizliği için).

```bash
./scripts/find-large.sh /path/to/dir 100  # 100MB'den büyük dosyaları bul
```

## 🛠️ Kurulum

```bash
git clone https://github.com/BoraAITA/devtools.git
cd devtools
chmod +x scripts/*.sh
```

## 📄 Lisans

MIT License
