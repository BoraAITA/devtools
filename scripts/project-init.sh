#!/bin/bash
# project-init.sh - Yeni proje yapısı oluştur

TYPE=$1
NAME=$2

if [ -z "$TYPE" ] || [ -z "$NAME" ]; then
  echo "Kullanım: ./project-init.sh <tip> <proje-adı>"
  echo ""
  echo "Tipler:"
  echo "  react    - React projesi"
  echo "  nodejs   - Node.js API"
  echo "  python   - Python projesi"
  echo "  shell    - Shell script projesi"
  exit 1
fi

mkdir -p "$NAME"
cd "$NAME" || exit

case "$TYPE" in
  react)
    mkdir -p src/components src/styles public
    echo '<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>'"$NAME"'</title>
</head>
<body>
    <div id="root"></div>
    <script src="src/index.js"></script>
</body>
</html>' > public/index.html
    echo "// $NAME" > src/index.js
    echo '{"name":"'"$NAME"'","version":"1.0.0","scripts":{"dev":"vite","build":"vite build"}}' > package.json
    echo "✅ React projesi oluşturuldu: $NAME"
    ;;
  nodejs)
    mkdir -p src/routes src/middleware
    echo 'const express = require("express");
const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (req, res) => {
  res.json({ message: "Merhaba Dunya!" });
});

app.listen(PORT, () => {
  console.log(`Sunucu ${PORT} portunda calisiyor`);
});' > src/index.js
    echo '{"name":"'"$NAME"'","version":"1.0.0","main":"src/index.js","scripts":{"start":"node src/index.js","dev":"nodemon src/index.js"}}' > package.json
    echo "✅ Node.js projesi oluşturuldu: $NAME"
    ;;
  python)
    mkdir -p "$NAME"
    echo '# '"$NAME"'

def main():
    print("Merhaba Dunya!")

if __name__ == "__main__":
    main()' > "$NAME/main.py"
    echo "__version__ = '0.1.0'" > "$NAME/__init__.py"
    echo "✅ Python projesi oluşturuldu: $NAME"
    ;;
  shell)
    mkdir -p scripts
    echo '#!/bin/bash' > scripts/main.sh
    echo 'echo "Merhaba Dunya!"' >> scripts/main.sh
    chmod +x scripts/main.sh
    echo "✅ Shell projesi oluşturuldu: $NAME"
    ;;
  *)
    echo "❌ Bilinmeyen tip: $TYPE"
    exit 1
    ;;
esac

git init
git add -A
git commit -m "🎉 Proje oluşturuldu"
echo "✅ Proje hazır: $NAME/"
