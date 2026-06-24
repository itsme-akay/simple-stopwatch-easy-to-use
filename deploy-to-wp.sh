#!/bin/bash
# Deploy this plugin (current git working tree) to WordPress.org SVN.
# Usage: ./deploy-to-wp.sh <version>
# Example: ./deploy-to-wp.sh 1.2.0

set -e

VERSION="$1"
if [ -z "$VERSION" ]; then
  echo "Usage: ./deploy-to-wp.sh <version>   (e.g. ./deploy-to-wp.sh 1.2.0)"
  exit 1
fi

PLUGIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SVN_DIR="$HOME/Desktop/stopwatch-svn"
SLUG="simple-stopwatch-easy-to-use"

echo "==> Checking SVN working copy at $SVN_DIR"
if [ ! -d "$SVN_DIR" ]; then
  echo "==> Not found, checking out fresh copy..."
  svn checkout "https://plugins.svn.wordpress.org/$SLUG/" "$SVN_DIR"
else
  echo "==> Updating existing checkout..."
  svn update "$SVN_DIR"
fi

echo "==> Copying plugin files into trunk"
rsync -a --delete \
  --exclude='.git' --exclude='.gitignore' --exclude='deploy-to-wp.sh' \
  --exclude='.DS_Store' \
  "$PLUGIN_DIR/" "$SVN_DIR/trunk/"

echo "==> Moving image assets to top-level /assets/"
mkdir -p "$SVN_DIR/assets"
cp "$SVN_DIR"/trunk/assets/icon-*.png   "$SVN_DIR/assets/" 2>/dev/null || true
cp "$SVN_DIR"/trunk/assets/banner-*.png "$SVN_DIR/assets/" 2>/dev/null || true
cp "$SVN_DIR"/trunk/assets/images/screenshot-*.png "$SVN_DIR/assets/" 2>/dev/null || true

echo "==> svn add new files"
cd "$SVN_DIR"
svn add --force trunk assets > /dev/null

echo "==> Committing trunk (version $VERSION)"
svn commit -m "Update to $VERSION"

echo "==> Tagging $VERSION"
if svn ls "https://plugins.svn.wordpress.org/$SLUG/tags/$VERSION/" > /dev/null 2>&1; then
  echo "==> Tag $VERSION already exists on the server, skipping tag step."
else
  svn copy trunk "tags/$VERSION"
  svn commit -m "Tagging $VERSION"
fi

echo "==> Done. Changes will appear on wordpress.org within a few hours."
