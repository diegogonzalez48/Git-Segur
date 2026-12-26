#!/usr/bin/env bash
# Instal·la gitleaks amb la versió i l'empremta fixades. Ús: sudo ./installa-gitleaks.sh
set -euo pipefail
VERSIO=8.30.1
EMPREMTA=551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb

[ "$(uname -m)" = x86_64 ] || { echo "Aquest guió només porta l'empremta per a x86_64." >&2; exit 1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "$tmp/g.tgz" \
  "https://github.com/gitleaks/gitleaks/releases/download/v$VERSIO/gitleaks_${VERSIO}_linux_x64.tar.gz"
echo "$EMPREMTA  $tmp/g.tgz" | sha256sum -c --quiet
tar -xzf "$tmp/g.tgz" -C "$tmp" gitleaks
install -m 755 "$tmp/gitleaks" /usr/local/bin/gitleaks
gitleaks version
