#!/bin/bash
# يبني الملف النهائي index.html من مجلد src
cd "$(dirname "$0")"
{ cat src/00_head.html; cat three.min.js; echo; echo "</script><script>"; cat src/02_core.js src/03_world.js src/04_car.js src/05_ai.js src/06_game.js; echo "</script></html>"; } > index.html
echo "تم: index.html"
