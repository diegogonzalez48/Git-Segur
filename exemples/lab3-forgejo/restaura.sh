#!/usr/bin/env bash
# Restaura una còpia en un git01 nou, amb Forgejo ja instal·lat. SUBSTITUEIX el que hi hagi.
# Ús: sudo ./restaura.sh fitxer.tar.zst --substitueix
set -euo pipefail
[ "${2:-}" = --substitueix ] || { sed -n '2,3p' "$0"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "Cal sudo." >&2; exit 1; }
f=$(readlink -f "$1")
( cd "$(dirname "$f")" && sha256sum -c "$(basename "$f").sha256" )
systemctl stop forgejo
rm -rf /var/lib/forgejo /etc/forgejo
tar -C / --zstd --numeric-owner -xpf "$f"
chown -R git:git /var/lib/forgejo; chown -R root:git /etc/forgejo
systemctl start forgejo
sleep 3
mal=0
while read -r r; do
  sudo -u git git -C "$r" fsck --no-progress >/dev/null 2>&1 && echo "bé   ${r##*/repositories/}" || { echo "MAL  $r"; mal=1; }
done < <(find /var/lib/forgejo/data/forgejo-repositories /var/lib/forgejo/repositories -maxdepth 2 -name '*.git' -type d 2>/dev/null)
sudo -u git sqlite3 /var/lib/forgejo/data/forgejo.db 'PRAGMA integrity_check;'
exit $mal
