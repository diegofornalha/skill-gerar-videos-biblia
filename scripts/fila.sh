#!/bin/sh
# O script de verdade fica no motor (ferramentas/fila.sh), para qualquer sessão alcançar no Mac. Este só o chama.
exec sh "${VIDEOS_DIR:-$HOME/Desktop/vídeos}/motor/ferramentas/fila.sh" "$@"
