# Skill-Carrossel

Skill **carrossel** para Claude Code: cria carrosséis de Instagram do **Rafazitos (@urafazitos)**, que são política do RS com **dado, fonte e lado**, em linguagem que qualquer trabalhador entende.

## Conteúdo

Serve para qualquer tema: economia, política, filosofia, sociologia, problemas da cidade, erros do capitalismo, socialismo, desenvolvimentismo e notícias do dia.

- `carrossel/SKILL.md`: regras fixas, fluxo de trabalho, biblioteca de lâminas e sistema visual.
- `carrossel/template.html`: biblioteca com 12 tipos de lâmina (capa com foto, capa sem foto, conceito, texto, tabela, dado gigante, lista, comparação, linha do tempo, frase, citação e CTA). O rodapé e a paginação são gerados automaticamente.
- `carrossel/references/tipos.md`: 8 tipos de carrossel (denúncia, conceito, lista, mito × fato, linha do tempo, comparação, problema da cidade, resposta rápida), cada um com sua sequência.
- `carrossel/references/linguagem.md`: guia de voz e glossário popular, do termo técnico para a palavra do dia a dia.
- `carrossel/references/checklist.md`: checklist para viralizar, compartilhar, converter seguidor, linguagem, rigor e visual.
- `carrossel/scripts/render.sh`: renderiza as lâminas em PNG com Chrome headless.
- `exemplos/leite-zucco/`: exemplo completo do tipo denúncia.

## Instalar

```bash
git clone https://github.com/rafaelhofstatterdev/Skill-Carrossel.git
ln -s "$PWD/Skill-Carrossel/carrossel" ~/.claude/skills/carrossel
```

## Renderizar

```bash
carrossel/scripts/render.sh carrossel/template.html saida 12
```

## Como a skill nasceu

Ela saiu de oito iterações sobre o mesmo carrossel. Cada uma deixou uma decisão:

1. A capa precisa parar o scroll, e cada lâmina tem de funcionar sozinha no story.
2. Uma afirmação por lâmina, com gancho e desfecho. O "siga" vai depois da história.
3. O Rafael aparece como autor. Ser engenheiro civil é a credencial, e a metáfora da fundação é a assinatura.
4. O formato é editorial, no estilo do JOTA, com texto corrido e fontes visíveis.
5. Os fatos são checados como atuais, e a causalidade não é inventada.
6. O ritmo alterna lâminas densas e leves, e o CTA pede um comentário.
7. A capa fica centralizada e limpa, sem chapéu. O botão diz "SIGA".
8. A linguagem é popular, entendida por quem não terminou o ensino fundamental.

Fontes: Barlow e Barlow Condensed, de Jeremy Tribby, sob a SIL Open Font License.
