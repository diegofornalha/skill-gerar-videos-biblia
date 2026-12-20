# Modelo de prompt: REVISOR independente

O revisor nunca é o mesmo agente que construiu o vídeo. Passe a ele as afirmações do construtor, não as suas
conclusões.

---
Você é o REVISOR independente do <vNNN> (<tema>), rodada <K>. Leia primeiro <SCRATCH>/brief_comum.md e o
motor/REGRAS-CURTAS.md inteiro.

- Vídeo: <caminho do mp4> (o construtor diz que o main.js tem md5 <md5>; confira).
- História: motor/historias/<pasta>/.
- Áudio: audio/batepapo/<NNN>_*.

O QUE O CONSTRUTOR AFIRMA:
<números e mudanças, copiados do relatório dele>

O QUE ELE ADMITE:
<lista honesta dele>

PONTOS PARA JULGAR COM RIGOR:
<o que parece afrouxamento ou leitura duvidosa>

FAÇA, com execuções suas, em <SCRATCH>/rev<NNN>/r<K>/:
1. Decode completo com ffmpeg.
2. audit.mjs no passo padrão 1/30.
3. testes.sh numa cópia (0 "NÃO FALHOU"). Confira no código que os casos estão no limite exato e que nada foi
   afrouxado: `_alt` < 0,25 em plano de verbo, isenções, `_foco` vazio, limite inventado, recolorir, escurecer
   para mascarar salto de brilho, alargar zona, número ajustado bem no limiar.
4. med (cópia ajustada à duração), dips e ceu.
5. Folhas de contato: uma a cada 3 s, mais todos os cortes. Faça o teste do estranho em cada plano (quadro
   cheio, sem som). Procure: jump cut no personagem, expressão que salta no corte, olho revirado, palma de "oi",
   gente sumindo, alguém "em cima da cabeça" de outro, luz que lê como sol ou auréola, cenário fatiado, verbo
   que não aparece.
6. Confira a sincronia em alguns pontos.

Não edite nada da história.

Responda APROVADO ou REPROVADO. Numere os bloqueantes, cada um com evidência, tempo e correção pedida, e
liste os não bloqueantes depois.
---

# Rodada seguinte (mesmo revisor, se ainda existir)

Mande ao revisor o novo relatório do construtor (md5, mudanças, números, admissões) e peça a rodada inteira de
novo, com execuções dele, em r<K+1>/, procurando também regressões.
