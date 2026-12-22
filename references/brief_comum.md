# Série "Cartoon 3D": regras comuns para construtores e revisores

`$VIDEOS_DIR` é a pasta da série (padrão `~/Desktop/vídeos`). `$SCRATCH` é a pasta de trabalho que o orquestrador passou.

Desenhos bíblicos para crianças, na vertical: 1080×1920, 30 fps.
- Motor: $VIDEOS_DIR/motor
  - historias/<pasta>/partes/*.js: montar.py gera o main.js.
  - render.sh renderiza com a trava /tmp/render-videos-biblia.lock.
  - audit.mjs: use o passo padrão 1/30.
  - testes.sh: nenhum caso pode dar "NÃO FALHOU".
  - med.mjs: tem tempos fixos até 51 s. Para vídeo mais longo, faça uma cópia ajustada. A variação de brilho tem que ficar ≤30 em 0,5 s.
  - dips.mjs e ceu.mjs.
- Regras: motor/REGRAS-CURTAS.md. Leia inteiro.
- Áudios: $VIDEOS_DIR/audio/batepapo/NNN_* (mp3, _timestamps.json, _texto.txt).
- Vídeos: $VIDEOS_DIR/video/vNNN/.

## Conteúdo
- Sem violência nem sangue.
- Deus só como luz, nunca disco, sol ou auréola.
- Nenhuma letra ou texto na tela.
- Nada sensual.
- Nenhum "mau" marcado por pele mais escura.
- O verbo da narração tem que aparecer na tela.
- Teste do estranho (regras 107/162): quadro cheio, sem som, e dá para entender o que acontece.

## Contrato da página
- `_foco`: todo plano tem.
- `_alt`: ≥0,25 nos planos de verbo.
- CITA: quem é citado tem que estar no `_foco` (regra 52).
- `_grupo`: obrigatório quando a fala é de grupo.
- Casos de teste no LIMITE EXATO (regra 140).

## Proibido afrouxar
- Baixar `_alt`.
- Isenções como `_naoOk`, `_foco=[]` ou flag=false.
- Inventar limites.
- Recolorir para escapar de checagem.
- Escurecer para mascarar salto de brilho.
- Alargar zona para validar algo.
- Ajustar número exatamente no limiar.

## Segurança
- Nunca use rm fora das suas pastas.
- NUNCA use pkill ou killall. Mate só os PIDs que você mesmo iniciou.
- No macOS, limite tempo com: perl -e 'alarm N; exec @ARGV'.
- Não faça commit nem push.
- Nunca escreva direto em /tmp. Use a pasta de trabalho indicada no scratchpad $SCRATCH (o scratchpad da sessão que orquestra).
- Outros processos de render e testes na máquina são de outras histórias. Não mexa neles.

## Cenário em 3D (só para história com `cena.js` + `lib/mundo3d.js`)
- Guia: motor/video-biblia/CENARIO-3D.md, inteiro. Modelo: motor/historias/182-magos-cenario3d/cena.js.
- Nela não existem `partes/`, `montar.py`, `main.js`, `testes.sh`, `dips` nem `ceu`: siga a seção "Conferência" do guia. O md5 a conferir é o do `cena.js`.
- Cenário sem contorno de tinta é o estilo, não um defeito. O contorno fica só nas pessoas e no que elas seguram.
- Chão: em TODO plano, olhe os cantos de baixo do quadro. Faixa lisa da cor do céu (vermelha, azul) = o piso acabou antes da câmera: BLOQUEANTE.
- As histórias no formato antigo continuam com as regras de cima.
