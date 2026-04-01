#!/bin/bash
set -euo pipefail

TALK_DIR="$(cd "$(dirname "$0")" && pwd)"
SITE_DIR="$HOME/januschka.com"
TARGET="$SITE_DIR/blinkon21"

echo "==> Building slides..."
python3 "$TALK_DIR/build_slides.py"

echo "==> Publishing to $TARGET"
rm -rf "$TARGET"
mkdir -p "$TARGET"

# Copy the built HTML
cp "$TALK_DIR/index.html" "$TARGET/index.html"

# Copy images and memes
cp -r "$TALK_DIR/img" "$TARGET/img"
cp "$TALK_DIR/meme-fine.jpg" "$TARGET/meme-fine.jpg"
cp "$TALK_DIR/meme-context.jpg" "$TARGET/meme-context.jpg"

echo "==> Committing..."
cd "$SITE_DIR"
git add blinkon21/index.html blinkon21/img blinkon21/meme-fine.jpg blinkon21/meme-context.jpg
git commit -m "Add BlinkOn 21 talk: Closing the loop in Chromium dev"

echo "==> Pushing..."
git push

echo "==> Done! https://www.januschka.com/blinkon21/"
