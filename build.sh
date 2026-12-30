#!/bin/sh
# Usage: ./build.sh JDK21_BIN VERSION
# Joins packs/*/assets into dist/fenix-textures-VERSION.zip. The same files always give the same sha1.
set -e
cd "$(dirname "$0")"
[ -n "$2" ] || { echo "Usage: ./build.sh JDK21_BIN VERSION"; exit 1; }
OUT="dist/fenix-textures-$2.zip"
# Players may still be using a published link, so its file must never change.
[ ! -e "$OUT" ] || { echo "$OUT already exists: choose a new version"; exit 1; }

repeated="$(for p in packs/*/; do (cd "$p" && find assets -type f); done | sort | uniq -d)"
if [ -n "$repeated" ]; then
    echo "These files are in more than one folder. Join them by hand in packs/shared:"
    echo "$repeated"
    exit 1
fi

rm -rf out
mkdir -p out/pack dist
cp pack.mcmeta out/pack/
for p in packs/*/; do
    name="$(basename "$p")"
    cp -r "${p}assets" out/pack/
    for text in "$p"*.txt; do
        [ -e "$text" ] || continue
        mkdir -p "out/pack/licenses/$name"
        cp "$text" "out/pack/licenses/$name/"
    done
done
(cd out/pack && find . -type f | sed 's#^\./##' | LC_ALL=C sort > ../files.txt)
# Fixed date and order, so that the sha1 changes only when a texture changes.
(cd out/pack && "$1/jar" --create --no-manifest --date=2026-01-01T00:00:00Z --file ../pack.zip @../files.txt)
mv out/pack.zip "$OUT"
sha1sum "$OUT"
