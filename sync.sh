#!/bin/sh
# huis-dashboard · wordt door Home Assistant uitgevoerd na elke ophaalronde
# (shell_command.huis_sync in packages/dashboard_sync.yaml).
# Kopieert www/* naar /config/www/ en packages/*.yaml naar /config/packages/,
# alleen bestanden die echt veranderd zijn. De vorige versie gaat eerst naar
# /config/.huis_sync_backup/<datum-tijd>/. Andere bestanden blijven onaangeroerd.
SRC=${SRC:-/tmp/huis_sync}
CONFIG=${CONFIG:-/config}
BK="$CONFIG/.huis_sync_backup/$(date +%Y%m%d-%H%M%S)"
PKG=0

kopieer() {  # $1 = bron, $2 = doel
  if [ -f "$2" ] && cmp -s "$1" "$2"; then return 1; fi
  if [ -f "$2" ]; then mkdir -p "$BK" && cp -p "$2" "$BK/" || return 2; fi
  cp "$1" "$2.nieuw" && mv "$2.nieuw" "$2" || return 2
  echo "bijgewerkt: ${2#$CONFIG/}"
  return 0
}

mkdir -p "$CONFIG/www" "$CONFIG/packages"
for f in "$SRC"/www/*; do
  [ -f "$f" ] || continue
  kopieer "$f" "$CONFIG/www/$(basename "$f")"; [ $? -eq 2 ] && exit 2
done
for f in "$SRC"/packages/*.yaml; do
  [ -f "$f" ] || continue
  kopieer "$f" "$CONFIG/packages/$(basename "$f")"; r=$?
  [ $r -eq 2 ] && exit 2
  [ $r -eq 0 ] && PKG=1
done
[ "$PKG" = 1 ] && echo "PAKKETTEN_GEWIJZIGD"
exit 0
