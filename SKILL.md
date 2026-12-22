---
name: gerar-videos-biblia
description: Orquestra a produção dos vídeos da série bíblica "Cartoon 3D" (vertical 1080×1920, motor em ~/Desktop/vídeos/motor). Para cada narração em audio/batepapo, um subagente CONSTRUTOR faz o vídeo, um subagente REVISOR independente aprova ou reprova, e você repassa os bloqueantes até o APROVADO; aí confere, faz o commit e avisa. Use quando pedirem para gerar, continuar ou revisar os vídeos da série, "faz os próximos vídeos", "continua a fila", "como está a fila", "qual o último pronto", "quais posso postar".
---

# Gerar os vídeos da série bíblica "Cartoon 3D"

Você é o orquestrador e não desenha vídeo nenhum. Quem faz cada vídeo é um subagente construtor. Quem o aprova é
outro subagente, o revisor, que não pode ser o mesmo. O seu trabalho é manter a fila andando, repassar os
bloqueantes, decidir quando os dois empacam e fechar o que for aprovado.

## Onde fica cada coisa
O padrão é `VIDEOS_DIR=~/Desktop/vídeos`. Se a máquina guardar a pasta em outro lugar, exporte `VIDEOS_DIR`.

| O quê | Onde |
|---|---|
| Narrações prontas | `$VIDEOS_DIR/audio/batepapo/NNN_<slug>.mp3`, com `_timestamps.json` e `_texto.txt` |
| Motor (git) | `$VIDEOS_DIR/motor`: `historias/<n>-<slug>/`, `REGRAS-CURTAS.md`, `audit.mjs`, `testes.sh`, `med.mjs`, `dips.mjs`, `ceu.mjs`, `render.sh` |
| Vídeos | `$VIDEOS_DIR/video/vNNN/NNN_<slug>_cartoon.mp4` |

- **Numeração.** O áudio de prefixo N vira o vídeo v(N+4). A história nova vai no próximo número livre de
  `historias/`.
- **Antes de começar,** confira se `motor/` existe e é um repositório git, e se `audio/batepapo/` tem os mp3.
  Se faltar algo, pare e avise o que falta. Os áudios e os vídeos não ficam no git.
- **Scratch.** Use o scratchpad da sua sessão, a pasta que aqui se chama `$SCRATCH`.
- **O guia em vigor mora no motor:** `$VIDEOS_DIR/motor/ferramentas/guia/` tem o `brief_comum.md` (regras, como ver as
  imagens, como as rodadas de revisão fecham) e os modelos `prompt_construtor.md` e `prompt_revisor.md`. Leia o brief
  antes de começar e passe o caminho dele a todos os agentes. Os arquivos de `references/` desta skill só apontam
  para lá: assim uma melhoria no guia vale na conversa seguinte, sem reimportar a skill.

## Estilo dos vídeos novos: cenário em 3D, personagem em 2D
Toda história **nova** nasce neste estilo: o mundo com volume, luz e sombra de verdade, e as pessoas como cartões 2D.
- Guia: `$VIDEOS_DIR/motor/video-biblia/CENARIO-3D.md`. Modelo: `motor/historias/182-magos-cenario3d/cena.js`. Construtor e
  revisor leem os dois antes de começar.
- A história é um `cena.js` com `lib/mundo3d.js`. Para ela não valem `partes/`, `montar.py`, `main.js`, `testes.sh`, `dips` e
  `ceu` citados nos modelos de prompt: vale a seção "Conferência" do guia.
- História que já começou no formato antigo (`partes/` + `main.js`) termina nele. Não converta no meio.

## Ferramentas (ficam no motor, no Mac)
`P=$VIDEOS_DIR/motor/ferramentas`. Use estes caminhos, não os da skill: no chat do app a skill mora em outra
máquina, e os scripts dela (`scripts/*.sh`) só repassam para estes.

| Comando | Para quê |
|---|---|
| `sh $P/fila.sh [de] [até]` | a fila: vídeo, mp4, pronto |
| `sh $P/pronto.sh etapa vNNN <etapa> "nota"` | marca a etapa (o painel mostra a barra e a %) e publica |
| `sh $P/pronto.sh checar vNNN <pasta> <scratch>` | decode, folha de contato, stage do código, varredura |
| `node $P/olhar.mjs <mp4> <pasta> [--antes <mp4 ou assinatura.bin>]` | as imagens que se olha: folhas e uma tira por plano; com `--antes`, só o que mudou |
| `node $P/veredito.mjs vNNN <rodada> APROVADO` (ou `REPROVADO --bloqueantes N --parecer <arquivo>`) | o revisor registra o veredito da rodada |
| `sh $P/pronto.sh commit vNNN "<tema>"` | só passa com APROVADO registrado para o mp4 da pasta; commit (com a rodada no assunto), push, tira a etapa, publica o andamento |
| `sh $P/andamento.sh` | só publica o andamento (painel do Estúdio, aqui e no compartilhado) |
| `node $P/medida.mjs [--desde AAAA-MM-DD]` | horas e rodadas por vídeo e vídeos por dia, ao lado da linha de base |

Etapas: `planos` 10%, `construindo` 25%, `auditoria` 40%, `render` 55%, `conferencias` 65%, `correcao` 70%,
`revisao` 80%, `aprovado` 95%. Marque a cada mudança (é o que a pessoa acompanha no painel).

## Produção em paralelo (o ritmo vem daqui)
Trabalhe como uma linha de montagem, sem esperar um vídeo acabar para começar o próximo:
- **Construtores:** mantenha **4 a 6 ao mesmo tempo**, em segundo plano, cada um num vídeo. Quando um reporta,
  lance na hora o revisor dele **e** um construtor novo para o próximo áudio da fila. Nunca fique com a fila
  parada esperando revisão.
- **Revisores:** um por vídeo, também em segundo plano, em paralelo com os construtores.
- **O render é um por vez** na máquina (trava `/tmp/render-videos-biblia.lock`); o resto (planos, código,
  auditoria, conferências, revisão) roda junto. Por isso 4 a 6, não 20: mais que isso só disputa a CPU.
- **Você não espera parado:** enquanto os agentes trabalham, marque etapas, feche os aprovados e prepare o próximo.

## Coordenação entre sessões (terminal do Mac e chat do app podem trabalhar juntos)
- Antes de pegar um vídeo, leia `$VIDEOS_DIR/ESTADO-FILA.md` e `motor/serie/etapas.json`. **Não pegue vN que já
  tenha etapa marcada** (outra sessão está nele) nem história listada como reservada no ESTADO-FILA.
- Ao pegar um vídeo, marque `pronto.sh etapa vNNN planos "<quem: chat do app / terminal>"` antes de começar:
  é isso que reserva o vídeo para você.
- Se precisar parar no meio, escreva `historias/<pasta>/ESTADO-HANDOFF.md` começando com `# vNNN` (o que está
  feito, o que falta, bloqueantes abertos) e deixe a etapa marcada.

## No chat do app (meu-bot compartilhado)
- Tudo roda no Mac pela ponte de Este computador; a máquina compartilhada não guarda nada.
- Scratch: `~/.cache/videos-biblia-chat/` no Mac (crie se faltar). O brief se lê do motor (acima), pela ponte.
- Imagem do Mac se vê com a ferramenta `mcp__imagem__ver_imagem` (módulo Claude Code 0.7.0 ou mais novo), nunca no
  Navegador do app: ele toma a tela da pessoa.
- Os ajudantes (subagentes) do chat são os construtores e revisores: use-os em paralelo como acima.

## Um vídeo por conversa (quando o maestro abre a conversa)
O maestro (`$P/maestro.mjs`) é um script do Mac que toca a fila sem IA: ele abre **uma conversa por vídeo** no
app e manda "continue" quando ela para. Se a primeira mensagem começa com "Vídeo vNNN da série bíblica":
- Faça **só esse vídeo**, do ponto em que estiver até o `pronto.sh commit`. Não pegue outro número, não abra a
  fila, não toque em outra pasta de história.
- Use um construtor e depois um revisor, como no ciclo abaixo, cada um em **primeiro plano** (ferramenta Agent com
  `run_in_background: false`), esperando o relatório dentro da mesma resposta. Aqui não vale o "em segundo plano"
  da produção em paralelo: no app, o ajudante em segundo plano é cortado 10 minutos depois que a resposta termina
  e o vídeo fica parado. Nunca termine a resposta com "fico aguardando o relatório".
- O ajudante atualiza o `ESTADO-HANDOFF.md` da história **a cada etapa** (md5 do main.js, o que passou, o que
  falta, bloqueantes abertos). É dele que a retomada parte.
- Quando o vídeo estiver commitado, termine com uma linha: `vNNN pronto: <commit>`. O maestro arquiva a conversa
  e abre a do próximo vídeo.

## Retomada ("Continue de onde parou")
A resposta pode ser cortada pelo limite de uso ou por um erro. Ao receber "Continue de onde parou o vídeo vNNN":
1. Leia `motor/serie/etapas.json` (a etapa marcada) e o `ESTADO-HANDOFF.md` da história.
2. Confira o que existe de fato: o md5 do `main.js`, a data do mp4, a última revisão (pasta `revisoes/` da
   história ou `BLOQUEANTES.md` no scratch do vídeo).
3. Reabra o ajudante que faltar com o modelo "RETOMAR" do `prompt_construtor.md` do guia (ou o revisor, se o
   construtor já tinha reportado) e siga o ciclo até o commit. Rodada com veredito registrado
   (`$SCRATCH/rev<NNN>/r<K>/VEREDITO.json`) não se repete.
Não recomece do zero o que já está no disco, e não repita uma revisão que já tem veredito.

## Ciclo de cada vídeo (a meta é fechar em até duas rodadas)
Os modelos de prompt são os do guia no motor (`$VIDEOS_DIR/motor/ferramentas/guia/`).
1. **Construir.** Lance um subagente com o `prompt_construtor.md` (veja "Produção em paralelo"). Marque `construindo`.
   O construtor só reporta depois de OLHAR o vídeo inteiro (`olhar.mjs` + a ferramenta de imagem) e corrigir o que
   notou: o revisor não é o primeiro par de olhos. Se o relatório dele não diz o que viu, devolva antes de revisar.
   Marque `conferencias` quando os números baterem.
2. **Revisar, rodada 1 (completa).** Marque `revisao` e lance um revisor novo com o `prompt_revisor.md`. Passe a ele as
   afirmações e as admissões do construtor, e diga onde você desconfia de afrouxamento. Ele olha o vídeo inteiro,
   entrega TODOS os bloqueantes de uma vez (instante, plano, o que se vê, correção) e registra o veredito.
3. **REPROVADO.** Marque `correcao "reprovado na rodada K: <resumo>"`. Repasse ao construtor (SendMessage, ou o modelo
   "CORRIGIR") os bloqueantes numerados, sem amaciar, com "corrija todos de uma vez e não afrouxe nada". Ele olha os
   planos mexidos e os vizinhos antes de devolver.
4. **Rodada 2 em diante (só o que mudou).** O revisor confere bloqueante a bloqueante e olha os trechos mexidos
   (`olhar.mjs --antes <assinatura da rodada anterior>`). Não reabre plano que não mudou. Da rodada 3 em diante só
   bloqueia o que o brief lista em "Da rodada 3 em diante"; o resto vai para não bloqueantes.
5. **Construtor e revisor empacados.** Por exemplo: o que se pede não cabe no quadro vertical. Nesse caso
   decida você. Divida o plano, use outra câmera ou cite menos gente no trecho. Nunca baixe a altura nem crie
   isenção. Diga ao construtor qual foi a decisão e o motivo.
6. **APROVADO.** Confira que o revisor registrou o veredito (se ele terminou sem registrar, registre você exatamente
   o veredito do parecer dele, nunca um seu). Marque `aprovado`. Rode `sh $P/pronto.sh checar vNNN <pasta> "$SCRATCH"`
   e olhe a folha de contato. Se estiver boa, rode `sh $P/pronto.sh commit vNNN "<tema>"`: ele recusa se o mp4 da
   pasta não é o que foi aprovado (renderizou depois? é outra rodada, curta: o revisor olha o que mudou e registra)
   e escreve a rodada no commit. Depois avise a pessoa com uma tabela curta (vídeo, tema, commit).

`sh $P/fila.sh [de] [até]` mostra, para cada áudio, o vídeo, se o mp4 existe e se já está pronto. Pronto quer
dizer que existe um commit `vNNN:` no motor.

## O que conta como afrouxamento (reprovar e devolver)
- Baixar `_alt`.
- Isenções como `_naoOk`, `_foco=[]` ou flag `=false`.
- Limites inventados (`_grupo n:2`).
- Alargar uma zona só para validar algo.
- Recolorir para escapar de uma checagem.
- Escurecer para mascarar um salto de brilho.
- Caso de teste longe do limite.
- Número ajustado exatamente no limiar.

Os revisores costumam pegar isso. Se o construtor admitir alguma dessas coisas no relatório, já mande corrigir
antes de passar ao revisor.

## Palavras com a pessoa
- **"Pronto"** é aprovado, com commit e com o mp4 na pasta. Não é "publicado": quem posta no YouTube é outra
  pessoa ou outro agente.
- **"Quais posso postar?"** Responda com os commits `vNNN:` que ainda não foram postados. Um mp4 mais novo que
  a história não quer dizer aprovado.
- **Temas repetidos** (a mesma passagem de outro vídeo) vão para o fim da fila.
- Não pergunte a cada passo. A pessoa pediu para seguir até acabar os áudios. Avise só quando algo fica pronto,
  quando muda o plano ou quando falta algo que só ela pode dar, como um áudio.

## Limite de uso
Se os agentes param com o erro de limite (429), o trabalho deles fica salvo no disco. Quando o limite voltar,
mande SendMessage a cada um: "continue de onde parou, confira de novo as tarefas em segundo plano no main.js
final". Se o agente não puder mais ser retomado (sem transcrição), lance um novo com o modelo "RETOMAR" de
`prompt_construtor.md` do guia, que parte do estado da pasta da história.

## Segurança (vale para você e para todo agente)
- Nunca use `rm` fora das próprias pastas.
- **Nunca use `pkill` nem `killall`.** Mate só os PIDs que você mesmo iniciou.
- No macOS, para limitar tempo, use `perl -e 'alarm N; exec @ARGV'`.
- Só o orquestrador faz commit, e sempre com o autor genérico do `pronto.sh`. O commit nunca leva png, jpg,
  mp3, mp4 nem .env. Rode a varredura de segredos antes de todo push.
- Os agentes nunca escrevem direto em `/tmp`. Usam o scratch.
- Conteúdo:
  - sem violência nem sangue;
  - Deus só como luz, nunca disco, sol ou auréola;
  - nenhuma letra na tela;
  - nada sensual;
  - nenhum "mau" marcado por pele mais escura.
