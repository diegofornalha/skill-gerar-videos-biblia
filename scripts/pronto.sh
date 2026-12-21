#!/bin/sh
# O script de verdade fica no motor (ferramentas/pronto.sh), para qualquer sessão alcançar no Mac. Este só o chama.
exec sh "${VIDEOS_DIR:-$HOME/Desktop/vídeos}/motor/ferramentas/pronto.sh" "$@"
