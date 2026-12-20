#!/bin/sh
# Fecha um vídeo APROVADO pelo revisor, em duas etapas:
#   pronto.sh checar vNNN <pasta-da-historia> <scratch>
#       decode completo + folha de contato em <scratch>/sheet_vNNN.png (OLHE a folha) + stage só do código
#       + varredura de segredos no diff.
#   pronto.sh commit vNNN "<titulo curto>"
#       commit com autor genérico, push, abre o mp4.
# Ex.: pronto.sh checar v135 134-mateus18-irmao "$SCRATCH"
#      pronto.sh commit v135 "Mateus 18,15-20 aprovado na rodada 3"
set -e
V="${VIDEOS_DIR:-$HOME/Desktop/vídeos}"; M="$V/motor"
modo="$1"; v="$2"
case "$modo" in
checar)
  h="$3"; S="${4:-${TMPDIR:-.}}"
  [ -n "$v" ] && [ -n "$h" ] || { echo "uso: pronto.sh checar vNNN pasta [scratch]"; exit 2; }
  F=$(ls "$V/video/$v"/*.mp4 | head -1)
  ffmpeg -v error -i "$F" -f null - && echo "decode OK: $F"
  ffmpeg -v error -y -i "$F" -vf "fps=1/3,scale=216:384,tile=6x4" -frames:v 1 "$S/sheet_$v.png"
  echo "folha: $S/sheet_$v.png  (OLHE antes do commit)"
  cd "$M"
  git add "historias/$h"
  git diff --cached --name-only | grep -iE '\.(png|jpe?g|mp3|mp4|m4a|wav)$|\.env' | xargs -r git reset -q --
  n=$(git diff --cached | grep -icE '(api[_-]?key|secret|password|sk-[a-z0-9]{10,}|@[a-z0-9-]+\.(com|br))' || true)
  [ "$n" = "0" ] || { echo "PARADO: possível segredo no diff ($n linhas). Confira com git diff --cached e não faça commit."; exit 1; }
  git diff --cached --stat | tail -1
  ;;
commit)
  t="$3"; [ -n "$v" ] && [ -n "$t" ] || { echo "uso: pronto.sh commit vNNN \"titulo\""; exit 2; }
  cd "$M"
  [ -n "$(git diff --cached --name-only)" ] || { echo "nada em stage: rode 'checar' antes"; exit 1; }
  git -c user.name=meu-box -c user.email=noreply@example.com commit -q -m "$v: $t

Co-Authored-By: Claude <noreply@anthropic.com>"
  git push -q
  git log --oneline -1
  open "$(ls "$V/video/$v"/*.mp4 | head -1)" 2>/dev/null || true
  ;;
*) echo "uso: pronto.sh checar|commit ..."; exit 2;;
esac
