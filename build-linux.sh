#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$SCRIPT_DIR"

OUT="build/classes"
JARFILE="Suo5Server.jar"
MAIN_CLASS="Suo5Server"
SOURCE_FILE="Suo5Server.java"

if ! command -v javac >/dev/null 2>&1; then
    echo "javac not found. Please install a JDK and add it to PATH." >&2
    exit 1
fi

if ! command -v jar >/dev/null 2>&1; then
    echo "jar not found. Please install a JDK and add it to PATH." >&2
    exit 1
fi

rm -rf "$OUT"
mkdir -p "$OUT"

javac -encoding UTF-8 -Xlint:-options --release 8 -d "$OUT" "$SOURCE_FILE" || {
    javac -encoding UTF-8 -Xlint:-options -source 8 -target 8 -d "$OUT" "$SOURCE_FILE"
}

rm -f "$JARFILE"
jar cfe "$JARFILE" "$MAIN_CLASS" -C "$OUT" .

rm -rf "$OUT"
rmdir build 2>/dev/null || true

echo "Built $JARFILE"
if command -v java >/dev/null 2>&1; then
    echo "Run with: java -jar $JARFILE"
fi
