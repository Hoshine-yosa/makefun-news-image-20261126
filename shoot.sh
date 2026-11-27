#!/bin/sh
# Render poster.html to entry.png (1024x1024) with headless Chromium.
# Deterministic: same HTML in, same PNG bytes out. No network is used.
set -eu
DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CHROME="$HOME/.cache/ms-playwright/chromium-1255/chrome-linux64/chrome"
"$CHROME" --headless=new --no-sandbox --disable-gpu --disable-dev-shm-usage \
  --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=1024,1024 \
  --screenshot="$DIR/entry.png" "file://$DIR/poster.html" 2>/dev/null
python3 - "$DIR/entry.png" <<'PYEOF'
import sys
from PIL import Image
p = sys.argv[1]
im = Image.open(p)
assert im.size == (1024, 1024), im.size
print(f"entry.png: {im.size[0]}x{im.size[1]} {im.mode}")
PYEOF
ls -l "$DIR/entry.png"
