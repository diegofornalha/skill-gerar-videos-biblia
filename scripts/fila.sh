#!/bin/sh
# Mostra a fila: para cada áudio em audio/batepapo, o vídeo vN (N = prefixo + 4),
# se já tem mp4, se está "pronto" (commit no motor com "vN:") e a pasta da história.
# Uso: fila.sh [de] [até]     (prefixos de áudio; padrão: todos)
V="${VIDEOS_DIR:-$HOME/Desktop/vídeos}"
B="$V/audio/batepapo"; M="$V/motor"
de="${1:-0}"; ate="${2:-9999}"
prontos=$(git -C "$M" log --format=%s 2>/dev/null | grep -oE '^v[0-9]+' | sort -u)
printf "%-5s %-6s %-6s %-7s %s\n" AUDIO VIDEO MP4 PRONTO HISTORIA
for f in "$B"/[0-9]*_*.mp3; do
  n=$(basename "$f" | cut -d_ -f1); n=$((10#$n))
  [ "$n" -lt "$de" ] || [ "$n" -gt "$ate" ] && continue
  v="v$((n+4))"
  mp4=$(ls "$V/video/$v"/*.mp4 2>/dev/null | head -1); [ -n "$mp4" ] && mp4=sim || mp4=-
  echo "$prontos" | grep -qx "$v" && p=SIM || p=-
  h=$(git -C "$M" log --format=%s 2>/dev/null | grep -m1 "^$v:" | cut -c1-40)
  printf "%-5s %-6s %-6s %-7s %s\n" "$n" "$v" "$mp4" "$p" "$h"
done
