#!/bin/bash
# project-init.sh - Create new project structures

TYPE=$1
NAME=$2

if [ -z "$TYPE" ] || [ -z "$NAME" ]; then
  echo "Usage: ./project-init.sh <type> <project-name>"
  echo ""
  echo "Types:"
  echo "  react    - React project"
  echo "  nodejs   - Node.js API"
  echo "  python   - Python project"
  echo "  shell    - Shell script project"
  exit 1
fi

mkdir -p "$NAME"
cd "$NAME" || exit

case "$TYPE" in
  react)
    mkdir -p src/components src/styles public
    echo '<!DOCTYPE html>
<html lang="en">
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
    echo "✅ React project created: $NAME"
    ;;
  nodejs)
    mkdir -p src/routes src/middleware
    echo 'const express = require("express");
const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (req, res) => {
  res.json({ message: "Hello World!" });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});' > src/index.js
    echo '{"name":"'"$NAME"'","version":"1.0.0","main":"src/index.js","scripts":{"start":"node src/index.js","dev":"nodemon src/index.js"}}' > package.json
    echo "✅ Node.js project created: $NAME"
    ;;
  python)
    mkdir -p "$NAME"
    echo '# '"$NAME"'

def main():
    print("Hello World!")

if __name__ == "__main__":
    main()' > "$NAME/main.py"
    echo "__version__ = '0.1.0'" > "$NAME/__init__.py"
    echo "✅ Python project created: $NAME"
    ;;
  shell)
    mkdir -p scripts
    echo '#!/bin/bash' > scripts/main.sh
    echo 'echo "Hello World!"' >> scripts/main.sh
    chmod +x scripts/main.sh
    echo "✅ Shell project created: $NAME"
    ;;
  *)
    echo "❌ Unknown type: $TYPE"
    exit 1
    ;;
esac

git init
git add -A
git commit -m "🎉 Project created"
echo "✅ Project ready: $NAME/"
