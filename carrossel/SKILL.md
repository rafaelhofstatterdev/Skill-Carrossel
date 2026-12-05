---
name: carrossel
description: Cria, revisa e renderiza carrosséis de Instagram do Rafazitos (@urafazitos) em formato editorial 3:4 (1080×1440), com voz popular de trabalhador para trabalhador, dados com fonte, capa que para o scroll e lâminas que funcionam sozinhas no story. Use sempre que o usuário pedir um carrossel, post, lâminas, slides para Instagram, análise de carrossel ou adaptação de tema político/econômico para rede social do Rafazitos.
---

# Carrossel Rafazitos

Carrossel editorial assinado por Rafael (@urafazitos): **política do RS com dado, fonte e lado.** O objetivo é triplo: **viralizar** (alcançar quem não segue), **gerar envio** (DM e story) e **converter seguidor**. No longo prazo, construir Rafael como autoridade política, intelectual e popular.

## 1. Princípios (decididos)

1. **Popular de verdade.** O texto tem de ser entendido por um trabalhador sem ensino fundamental completo. Frase curta, palavra do dia a dia, segunda pessoa ("tu"). Termo técnico só traduzido:
   - concessão/PPP → "alugar o serviço: o Estado segue dono, mas uma empresa cuida e cobra de ti por muitos anos"
   - acionista → "o dono da empresa"
   - passivo → "as dívidas"
   - cesta básica → "a comida do mês"
   - Aneel → "o órgão que fiscaliza"
2. **Defende as ideias do Rafazitos.** Posição política, filosófica, sociológica e econômica explícita, mas chegando pelo bolso e pelo voto, nunca pelo conceito. Teoria (Kalecki, Gramsci etc.) vai para a legenda, não para a lâmina.
3. **Dado, fonte e lado.** Todo número tem fonte no rodapé da lâmina. Opinião é marcada como opinião. Nada de causalidade não provada: dado de contexto é apresentado como contexto ("é essa a conta que o novo governo encontra"), não como consequência.
4. **Autoridade com rosto.** Rafael aparece: foto na capa (P&B, escurecida) e uma lâmina de citação com foto colorida em fundo ocre. Credencial: engenheiro civil. Metáfora assinatura: *"Fundação errada não se conserta trocando a pintura."*
5. **Verifique a atualidade antes de escrever.** Pesquise o estado atual dos fatos (eleições, cargos, leis) com WebSearch. Erro de data destrói a credibilidade (ex.: tratar como futura uma eleição que já aconteceu).
6. **Briga com ideia, não com pessoa.** Sem apelido nem ataque pessoal.

## 2. Estrutura narrativa (7 lâminas é o padrão)

Escreva primeiro uma frase por "batida"; o número de frases é o número de lâminas. Nada de lâmina repetindo a mesma ideia com outras palavras.

| # | Função | Regra |
|---|---|---|
| 1 | **Gancho** | Um fato concreto e chocante em linguagem leiga, centralizado no meio, sobre foto P&B escurecida. ≤ 15 palavras. Ex.: "LEITE VENDEU A COMPANHIA DE LUZ DO RS POR R$ 100 MIL. ZUCCO HERDA A CONTA." Sem chapéu, sem subtítulo, sem CTA. |
| 2 | **Prova rápida** | O conteúdo mais concreto e compartilhável sobe para cá (tabela, número). Instagram pode mostrar a lâmina 2 primeiro: tem de funcionar sozinha. |
| 3–4 | **Explicação** | Título editorial próprio (conclusão primeiro) + 2–3 parágrafos curtos (~60–90 palavras), destaques em ocre/negrito. Nunca três lâminas densas seguidas. |
| 5 | **Dado gigante** | Número enorme (230px) + barra de proporção + legenda. Quebra o ritmo. |
| 6 | **Citação** | Foto de Rafael + nome + "Engenheiro civil · @urafazitos" + frase curta (≤ 12 palavras) com barra ocre. |
| 7 | **CTA curto** | Pergunta que gera comentário ("Tua conta de luz melhorou depois da privatização?") + "Comenta com a tua cidade." + botão contornado **"SIGA @URAFAZITOS"**. Pouco conteúdo. |

Alterne densidade: leve → tabela → texto → texto → dado → citação → leve.

## 3. Sistema visual

- **Formato:** 1080 × 1440 (3:4), igual em todas as lâminas (vira o tile da grade sem corte).
- **Cores:** carvão `#25282A` (fundo), ocre `#D99A00` (assinatura e destaques), gelo `#F2EEE4` (texto), granito `#A94732` (golpes pequenos). Nunca azul.
- **Fontes:** Barlow Condensed (títulos, números, rótulos; 800–900 na capa) em `assets/fonts`; Barlow (texto corrido, 400/700, Google Fonts). Nunca Barlow Condensed no texto corrido.
- **Tamanhos:** capa 104–150px caixa alta; títulos internos 76px sentence case; texto 42px/1.42; fonte do rodapé 27px; @ 30px.
- **Elementos fixos:** letreiro RAFAEL no canto superior direito; rodapé com @urafazitos, paginação em pontos e "ARRASTE →" (texto, não botão); fontes acima do rodapé com linha fina.
- **Não usar:** chapéu/kicker no canto superior esquerdo, seta em caixa tipo app, botão com sombra, subtítulo na capa, data de evento na capa, fundo milimetrado.

## 4. Fluxo de trabalho

1. **Pesquisar** fatos atuais e fontes (WebSearch). Anotar URL de cada dado.
2. **Definir o gatilho de envio**: para quem a pessoa manda e por quê (resolver uma discussão é o mais forte: "manda pro teu tio que acha que privatizar baixa a conta").
3. **Escrever** as 7 batidas e passar o texto no teste popular (§1).
4. **Montar** a partir de `template.html` (cada `<section class="s" id="sN">` é uma lâmina; `#sN` na URL renderiza só ela). Assets em `assets/`.
5. **Renderizar:** `scripts/render.sh <arquivo.html> <pasta-saida> [n_laminas]`.
6. **Revisar visualmente** cada PNG (sobreposição de texto, estouro no rodapé, foto cortando o título) e corrigir.
7. **Legenda** (`legenda.md`): primeira linha que recompensa quem leu, contexto e nuance, teoria se houver, pedido de envio específico, pergunta para comentário, lista de fontes com links, 3–5 hashtags.
8. **Checklist** em `references/checklist.md` antes de entregar.

## 5. Depois de postar

Medir por alcance, não por curtidas: compartilhamentos/alcance, alcance de não seguidores, novos seguidores/alcance, salvamentos, visitas ao perfil. Postar entre 19h e 21h, responder comentários na primeira hora, repostar as lâminas 2 e 5 isoladas nos stories. Comparar sempre com os próprios posts anteriores.

## Exemplo completo

`../exemplos/leite-zucco/` — carrossel final (v8), PNGs e legenda.
