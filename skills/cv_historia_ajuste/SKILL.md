# CV História Ajuste

Skill para reestruturar currículo em formato narrativo: revisão do Resumo profissional e dos blocos de experiência em 3 bullets temáticos (responsabilidades, ferramentas/métodos, resultados), com variação semântica das frases-gatilho.

## Quando usar

Use esta skill quando o usuário pedir para:
- "Ajustar o currículo"
- "Reestruturar os bullets"
- "Organizar as experiências profissionais"
- "Criar uma narrativa mais forte no CV"
- "Revisar o resumo profissional"
- Qualquer variação de "transformar bullets em história" ou "melhorar a estrutura do currículo"

## Diretrizes gerais (aplicar a todo o texto)

1. **Cada frase precisa ter contexto completo**: nenhuma frase solta ou fragmentada; cada uma deve informar algo concreto (experiência, atuação, competência, resultado).
2. **Densidade corporativa**: linguagem profissional com termos técnicos do setor (SLA, CRM, omnichannel, ouvidoria, mercado, etc.), sem jargão excessivo nem tom informal.
3. **Sinônimos para evitar redundância**: varie o vocabulário entre blocos para não repetir as mesmas palavras-chave de forma robótica, mantendo a precisão técnica.
4. **Não inventar nada novo**: reescreva apenas com o conteúdo existente; use sinônimos semânticos, nunca adicione informações, métricas ou resultados que não estavam no original.
5. **Primeira pessoa do passado**: todos os verbos no passado, primeira pessoa (não usar gerúndios soltos nem tempo presente).

## Passo 1: Revisão do Resumo profissional

Reescreva o Resumo mantendo as palavras-chave essenciais, com cada frase tendo contexto completo e densidade corporativa.

**Regras:**
- Cada frase deve ser completa e informativa (não fragmentar em sentenças curtas)
- Usar sinônimos para evitar repetição de termos entre frases (ex.: alternar "experiência do cliente" e "experiência do consumidor", "atendimento" e "atuação")
- Manter os números, ferramentas e conceitos originais
- Tom profissional e atrativo, em primeira pessoa do passado ou impessoal consistente com o resto do documento

## Passo 2: Reestruturação dos blocos de experiência

Transforme cada bloco de experiência profissional em exatamente **3 bullets**, seguindo esta estrutura:

### Bullet 1: Responsabilidades e atribuições
Descreva o escopo do trabalho, as áreas que cobria e as atribuições principais. Foque no **o quê** e **onde** você atuava.

**Frases-gatilho alternativas** (variar entre blocos):
- "Fui responsável por..."
- "Tive a atribuição de..."
- "Assumi a responsabilidade por..."
- "Minha função incluía..."
- "Tive como responsabilidade..."
- "Fui o encarregado de..."
- "Cabeu-me..."

### Bullet 2: Ferramentas, métodos e sistemas
Associe as ferramentas, métodos e sistemas que você usava para executar o trabalho. Explique **como** você fazia as coisas.

**Frases-gatilho alternativas** (variar entre blocos):
- "Utilizei..."
- "Empreguei..."
- "Apliquei..."
- "Recorri a..."
- "Vali-me de..."
- "Usei... para..."

### Bullet 3: Resultados obtidos
Destaque os resultados alcançados, métricas (se houver) e o impacto gerado. Foque no **o quê** você alcançou.

**Frases-gatilho alternativas** (variar entre blocos):
- "Consegui..."
- "Alcansei..."
- "Obtive..."
- "Garanti..."
- "Assegurei..."
- "Otimizei..."
- "Reduzi..." (para resultados específicos)
- "Proporcionei..."

## Passo 3: Ajuste final com li-human-pt

Depois de gerar a primeira versão dos bullets, chame a skill **li-human-pt** com as diretrizes de substituição das palavras-gatilho:

1. **Variar as frases-gatilho entre blocos**: não repetir "Fui responsável por", "Utilizando" e "Consegui" em todos os blocos; usar os substitutos listados acima.
2. **Manter primeira pessoa do passado** em todos os verbos (ex.: "Atuei na condução de..." em vez de "Atuo na condução de...").
3. **Evitar redundância de palavras-chave** entre blocos, usando sinônimos semânticos.
4. **Manter densidade corporativa e contexto em cada frase**.

## Palavras-chave

**Importante**: mantenha e organize as palavras-chave do conteúdo original. Não perca termos técnicos, nomes de ferramentas, siglas ou conceitos específicos da área.

Ao reestruturar:
1. Identifique as palavras-chave principais de cada bloco
2. Certifique-se de que todas permaneçam no texto reestruturado
3. Organize-as de forma fluida, sem parecer "ensacado"

## Texto fluido

O resultado deve ser **fluido** e contar uma **história organizada** sobre aquele bloco de experiência.

- Não use jargão excessivo
- Não faça lista de tarefas puramente mecânica
- Cada bullet deve começar com uma das frases-gatilho alternativas (variadas entre blocos)
- O texto deve ter coerência com o tom do currículo e ser natural de ler

## Estrutura de saída

Para cada experiência profissional:

```markdown
### [Nome da Empresa] ([Período])

**[Cargo]** — [Modalidade]

- [Frase-gatilho de responsabilidades] [descrição das atribuições].
- [Frase-gatilho de ferramentas] [como você conduzia o trabalho].
- [Frase-gatilho de resultados] [resultados obtidos], com foco na satisfação do cliente.
```

## Exemplo completo

**Antes (6 bullets):**
```markdown
### Ismafer Ferramentas (Set/2025 – Ago/2026)

**Assistente Administrativo (CX, Pós-Vendas)** — Remoto

- Realizei atendimento omnichannel em home office a clientes de marketplaces, com foco em Mercado Livre, tratando reclamações na plataforma e reduzindo o tempo de resposta e de retorno.
- Atendi por chat, WhatsApp, e-mail e ligações, acompanhando o SLA de cada atendimento para garantir agilidade e a satisfação do cliente.
- Utilizei ferramentas de CRM (Gobots, Magis5, Tracken, SMBot e Citel) para acompanhar os casos individualmente, mantendo o sistema atualizado e conduzindo o atendimento de ponta a ponta, até a resolução.
- Realizei a análise crítica do CRM utilizado pela empresa até a conclusão da migração, otimizando o acompanhamento individualizado de cada cliente e agilizando as demandas da equipe.
- Mantive contato com o setor de expedição para acompanhar os casos que dependiam dela, buscando a resolução mais ágil possível.
- Tive experiência com a liderança da equipe, orientando e concedendo as autorizações necessárias em cada caso, com análise crítica dos custos da solução proposta para a empresa, priorizando a satisfação do cliente.
```

**Depois (3 bullets, com variação semântica):**
```markdown
### Ismafer Ferramentas (Set/2025 – Ago/2026)

**Assistente Administrativo (CX, Pós-Vendas)** — Remoto

- Assumi a responsabilidade por realizar atendimento omnichannel em home office a clientes de marketplaces, com foco em Mercado Livre, tratei reclamações na plataforma, acompanhei o SLA de cada atendimento e mantive contato com o setor de expedição para buscar a resolução mais ágil possível.
- Empreguei ferramentas de CRM (Gobots, Magis5, Tracken, SMBot e Citel) para acompanhar os casos individualmente, mantive o sistema atualizado e conduzi o atendimento de ponta a ponta, até a resolução, além de realizar análise crítica do CRM utilizado pela empresa até a conclusão da migração.
- Obtive a redução do tempo de resposta e de retorno, otimizei o acompanhamento individualizado de cada cliente e agilizei as demandas da equipe, com foco na satisfação do cliente.
```

## Observações

- Cada bloco de experiência deve ter exatamente 3 bullets
- Não adicione bullets extras
- Mantenha o formato original do currículo (títulos, períodos, cargo, modalidade)
- Não inclua informações pessoais (nome, contato, localização)
- Não adicione resumo ou objetivos no topo, a menos que o usuário peça
- Use a mesma formatação do currículo original, mas com a nova estrutura interna
- Variar as frases-gatilho entre blocos evita somar repetição e torna a leitura mais natural