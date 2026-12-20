# Modelo de prompt: CONSTRUTOR (um vídeo novo)

Troque os campos <...>. Mande também o caminho do brief_comum.md (cópia no scratch).

---
Você é o CONSTRUTOR do vídeo <vNNN> da série "Cartoon 3D" (<referência bíblica, tema>).
Leia primeiro <SCRATCH>/brief_comum.md e o motor/REGRAS-CURTAS.md inteiro.

- Áudio: <VIDEOS_DIR>/audio/batepapo/<NNN>_<slug>.mp3, com o _timestamps.json e o _texto.txt.
- História nova: motor/historias/<próximo número livre>-<slug-curto>/. Parta da história aprovada mais recente
  e mais parecida (copie a estrutura de partes/, montar.py, testes.sh e p_audit*.js).
- Saída: <VIDEOS_DIR>/video/<vNNN>/<NNN>_<slug>_cartoon.mp4.

FAÇA:
1. Divida a narração em planos pelas palavras-gatilho do _timestamps.json. O verbo de cada trecho tem que
   aparecer na tela.
2. Defina `_foco`, `_alt` (≥0,25 nos planos de verbo) e `_grupo` em cada plano, e o CITA (regra 52).
3. Crie as regras de auditoria próprias da história, cada uma com um caso de teste que precisa falhar e outro
   no LIMITE EXATO (regra 140).
4. Rode a cadeia sobre o main.js final:
   - montar.py → audit.mjs no passo 1/30 (0 erros);
   - render.sh, que usa a trava;
   - decode com ffmpeg;
   - testes.sh (0 "NÃO FALHOU");
   - med (com cópia ajustada se o vídeo passar de 51 s), dips e ceu.
5. Monte a folha de contato e olhe com seus olhos. Faça o teste do estranho em cada plano.

Trabalhe em <SCRATCH>/<vNNN>/. Ao terminar, reporte:
- md5 do main.js;
- caminho do vídeo;
- números crus de cada etapa;
- tabela de planos (tempo, palavra-gatilho, o que se vê);
- lista honesta do que um revisor pode questionar.

Não faça commit.
---

# Modelo: RETOMAR um construtor (o agente antigo sumiu ou parou)

---
Você é o CONSTRUTOR do <vNNN>. Outro construtor parou no meio do trabalho; termine o que ele começou.
Leia <SCRATCH>/brief_comum.md.

- História: motor/historias/<pasta>/.
- Vídeo: <caminho>. Veja a data: ele pode ser anterior às correções.
- Revisões anteriores: <SCRATCH>/rev<NNN>/.

Bloqueantes abertos:
<lista numerada copiada da última revisão>

FAÇA:
1. Veja o estado atual: o código, a data do mp4 e o md5.
2. Corrija o que faltar, sem afrouxar.
3. Rode a cadeia inteira sobre o main.js final.

Reporte como acima.
---
