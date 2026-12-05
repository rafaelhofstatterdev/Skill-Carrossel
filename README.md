# Skill-Carrossel

Skill **carrossel** para Claude Code: cria carrosséis de Instagram do **Rafazitos (@urafazitos)**, que são política do RS com **dado, fonte e lado**, em linguagem que qualquer trabalhador entende.

## Conteúdo

- `carrossel/SKILL.md`: princípios, estrutura narrativa, sistema visual e fluxo de trabalho.
- `carrossel/template.html`: template de 7 lâminas (1080 × 1440).
- `carrossel/scripts/render.sh`: renderiza as lâminas em PNG com Chrome headless.
- `carrossel/references/checklist.md`: checklist para viralizar, compartilhar e converter seguidor.
- `carrossel/assets/`: letreiro, retrato e Barlow Condensed (OFL).
- `exemplos/leite-zucco/`: carrossel final "Leite vendeu a companhia de luz do RS por R$ 100 mil".

## Instalar

```bash
git clone https://github.com/rafaelhofstatterdev/Skill-Carrossel.git
ln -s "$PWD/Skill-Carrossel/carrossel" ~/.claude/skills/carrossel
```

## Renderizar

```bash
carrossel/scripts/render.sh exemplos/leite-zucco/carrossel.html saida 7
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
