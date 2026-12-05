---
name: carrossel
description: Cria, revisa e renderiza carrosséis de Instagram do Rafazitos (@urafazitos) sobre qualquer tema (economia, política, filosofia, sociologia, problemas da cidade, erros do capitalismo, socialismo, desenvolvimentismo, notícias do dia), em formato editorial 3:4 (1080×1440), linguagem popular de trabalhador para trabalhador, dados com fonte, capa que para o scroll e lâminas que funcionam sozinhas no story. Use sempre que pedirem carrossel, post, lâminas, slides para Instagram, análise de carrossel ou adaptação de um tema para a rede do Rafazitos.
---

# Carrossel Rafazitos

Carrossel assinado por Rafael (@urafazitos), engenheiro civil e militante. A assinatura editorial é **dado, fonte e lado**. Cada peça tem três metas: **viralizar** (alcançar quem não segue), **gerar envio** (DM e story) e **converter seguidor**. No longo prazo, a meta é construir Rafael como autoridade política e intelectual popular.

Arquivos desta skill:
- `template.html` é a biblioteca de lâminas, com 12 componentes prontos.
- `scripts/render.sh` gera os PNGs.
- `references/tipos.md` traz as sequências por tipo de carrossel.
- `references/linguagem.md` é o glossário popular e o guia de voz.
- `references/checklist.md` é o checklist final.
- `../exemplos/` guarda os carrosséis prontos que servem de referência de qualidade, não de molde.

## 1. Regras que nunca mudam

1. **Linguagem popular.** O texto tem de ser entendido por um trabalhador sem ensino fundamental completo:
   - frase curta e "tu";
   - o exemplo do bolso vem antes do conceito;
   - termo técnico só aparece traduzido (ver `references/linguagem.md`).
   
   Teoria e autores (Marx, Kalecki, Gramsci, Celso Furtado…) podem aparecer, mas sempre traduzidos. A citação acadêmica fica na legenda.
2. **Defende as ideias do Rafazitos.** A posição de esquerda e socialista é explícita, sem esconder o lado. Mas a crítica é a ideias e estruturas, não a pessoas. Sem apelido nem ataque pessoal. Toda crítica termina numa saída: entender, cobrar, se organizar.
3. **Dado, fonte e lado:**
   - todo número tem fonte no rodapé da lâmina e link na legenda;
   - opinião aparece como opinião;
   - nada de afirmar causalidade sem prova: dado de contexto se apresenta como contexto.
   - Antes de escrever, **pesquise com WebSearch se os fatos são atuais** (eleições, cargos, leis, preços). Uma data errada destrói a credibilidade.
4. **Uma ideia por lâmina.** Se duas lâminas dizem o mesmo, corta uma. Use quantas lâminas a história pede, em geral de 5 a 9.
5. **Cada lâmina se sustenta sozinha** no story: título próprio, sem "como vimos".
6. **Alterne a densidade.** Nunca três lâminas densas seguidas. Intercale com dado gigante, lista, frase ou citação.
7. **Rafael aparece.** A capa leva a foto em P&B ou a pergunta gigante, e uma lâmina de citação leva a foto colorida. Credencial: "Engenheiro civil · @urafazitos".
8. **Lei eleitoral.** Fora do período de campanha, nada de pedido explícito de voto.

## 2. Fluxo

1. **Entender o tema e escolher o tipo** em `references/tipos.md`: denúncia, conceito, lista, mito × fato, linha do tempo, comparação ou resposta rápida.
2. **Pesquisar** fatos, números e fontes, anotando a URL de cada um. Para conceitos, use definições de referência e um exemplo brasileiro concreto.
3. **Definir o gatilho de envio:** para quem a pessoa vai mandar e por quê. Resolver uma discussão ("manda pro teu tio que acha que…") é o gatilho mais forte.
4. **Escrever uma frase por batida.** O número de frases é o número de lâminas. Passe cada frase no teste popular.
5. **Montar:**
   - crie `carrosseis/<tema-em-kebab>/carrossel.html` copiando `template.html`;
   - copie ou ligue `assets/` ao lado do HTML;
   - apague as lâminas que não vai usar e reordene;
   - troque todo texto entre [colchetes].
   
   O script do template gera sozinho o id, o letreiro, a paginação, o @ e o "ARRASTE →".
6. **Renderizar:** `scripts/render.sh carrosseis/<tema>/carrossel.html carrosseis/<tema>/png <n>`.
7. **Revisar cada PNG** com Read: texto sobreposto, estouro no rodapé, foto cortando o título, linha órfã. Ajuste tamanho e `top` do `.corpo` e renderize de novo.
8. **Escrever a legenda** em `legenda.md`:
   - uma primeira linha que recompense quem já leu;
   - contexto e nuance, além da teoria;
   - o pedido de envio específico;
   - a pergunta para comentário;
   - as fontes com links;
   - de 3 a 5 hashtags.
9. **Passar `references/checklist.md`** e entregar os PNGs e a legenda.

## 3. Biblioteca de lâminas (`template.html`)

| Componente | Classe | Para quê |
|---|---|---|
| Capa com foto | `.s.capa` | Fato chocante ou consequência; foto P&B escurecida, texto centralizado |
| Capa sem foto | `.s.capa-tipo` | Pergunta ou conceito ("O que é socialismo?") |
| Conceito | `.verbete` `.classe` `.def` | Definição popular de um termo |
| Texto | `.tit` + `p` | Explicação: conclusão no título e 2–3 parágrafos curtos |
| Tabela | `.linha-t` | Até 5 itens com valor (vendas, preços, lucros) |
| Dado gigante | `.big` `.bar` `.leg` | Um número que choca, com barra de proporção |
| Lista | `.lista` | De 3 a 5 itens numerados (direitos, erros, passos) |
| Comparação | `.comp .l/.r` | Dois lados, mito × fato, capitalismo × socialismo |
| Linha do tempo | `.tempo` | De 3 a 5 marcos históricos |
| Frase | `.s.clara` `.frase` | A tese em até 10 palavras, fundo gelo, feita para story |
| Citação | `.s.citacao` | Rafael com foto e frase de até 12 palavras |
| CTA | `.btn` | Pergunta para comentário e **SIGA @URAFAZITOS** |

**Tamanhos de referência:**

| Elemento | Tamanho |
|---|---|
| Manchete da capa | 104–150px, caixa alta |
| Título interno | 76px |
| Texto corrido | 42px (36px se apertar) |
| Fonte do rodapé | 27px |

Se o texto estourar, encurte o texto antes de diminuir a fonte.

## 4. Sistema visual (não mudar)

- **Formato:** 1080 × 1440 (3:4) em todas as lâminas.
- **Cores:**

  | Cor | Hex | Uso |
  |---|---|---|
  | Carvão | `#25282A` | Fundo |
  | Ocre | `#D99A00` | Destaque |
  | Gelo | `#F2EEE4` | Texto e lâmina clara |
  | Granito | `#A94732` | Golpe pequeno |

  Nunca azul.
- **Fontes:** Barlow Condensed nos títulos, números e rótulos (800–900 na capa), em `assets/fonts`. Barlow no texto corrido. Nunca Barlow Condensed no texto corrido.
- **Elementos fixos:** letreiro RAFAEL no canto superior direito. Rodapé com @urafazitos, pontos de paginação e "ARRASTE →" em texto.
- **Proibido:**
  - chapéu ou kicker no canto superior esquerdo;
  - seta dentro de caixa;
  - botão com sombra;
  - subtítulo na capa;
  - data de evento na capa;
  - fundo milimetrado;
  - CTA com muito texto.

## 5. Depois de postar

- Avalie compartilhamentos, alcance de não seguidores, novos seguidores, salvamentos e visitas ao perfil, sempre em proporção ao alcance. Curtidas importam menos.
- Poste entre 19h e 21h e responda os comentários na primeira hora.
- Reposte isoladas nos stories as lâminas de tabela, dado e frase.
- Compare sempre com os posts anteriores da própria conta.
