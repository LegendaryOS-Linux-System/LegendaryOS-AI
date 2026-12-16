#!/bin/sh
# Instaluje zbudowaną aplikację (bit build --release) do ~/.local.
set -e
cd "$(dirname "$0")/.."
BIN=$(find . -type f -perm -u+x -name 'legendaryos-ai' -path '*release*' 2>/dev/null | head -n1)
[ -n "$BIN" ] || { echo "Najpierw: bit build --release"; exit 1; }
install -Dm755 "$BIN" "$HOME/.local/bin/legendaryos-ai"
install -Dm644 packaging/legendaryos-ai.desktop "$HOME/.local/share/applications/legendaryos-ai.desktop"
echo "Zainstalowano: ~/.local/bin/legendaryos-ai"
