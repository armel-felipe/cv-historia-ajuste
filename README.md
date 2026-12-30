# cv-historia-ajuste

Skill para reestruturar bullets de currículo em 3 categorias narrativas: responsabilidades, ferramentas/métodos e resultados.

## O que faz

Transforma bullets de experiência profissional em uma narrativa organizada de 3 bullets por bloco:

1. **Fui responsável por...** — responsabilidades e atribuições
2. **Utilizando...** — ferramentas, métodos e sistemas
3. **Consegui...** — resultados obtidos

Mantém e organiza palavras-chave do conteúdo original, criando um texto fluido que conta uma história sobre cada experiência.

## Instalação

### Via npx (recomendado)

```bash
npx cv-historia-ajuste install
```

O instalador detecta automaticamente o harness (Claude Code, OpenCode, etc.) e instala no local correto (global ou local).

### Instalação manual

#### Claude Code

**Global:**
```bash
mkdir -p ~/.claude/skills/cv_historia_ajuste
cp -r skills/cv_historia_ajuste/* ~/.claude/skills/cv_historia_ajuste/
```

**Local (no diretório do projeto):**
```bash
mkdir -p .claude/skills/cv_historia_ajuste
cp -r skills/cv_historia_ajuste/* .claude/skills/cv_historia_ajuste/
```

#### OpenCode

**Global:**
```bash
mkdir -p ~/.config/opencode/skills/cv_historia_ajuste
cp -r skills/cv_historia_ajuste/* ~/.config/opencode/skills/cv_historia_ajuste/
```

**Local (no diretório do projeto):**
```bash
mkdir -p .opencode/skills/cv_historia_ajuste
cp -r skills/cv_historia_ajuste/* .opencode/skills/cv_historia_ajuste/
```

#### Agentes (.agents/skills)

**Global:**
```bash
mkdir -p ~/.agents/skills/cv_historia_ajuste
cp -r skills/cv_historia_ajuste/* ~/.agents/skills/cv_historia_ajuste/
```

**Local (no diretório do projeto):**
```bash
mkdir -p .agents/skills/cv_historia_ajuste
cp -r skills/cv_historia_ajuste/* .agents/skills/cv_historia_ajuste/
```

### Via script de instalação

```bash
# Instala globalmente (todos os projetos)
./scripts/install.sh --global

# Instala localmente (apenas este projeto)
./scripts/install.sh --local
```

## Uso

Após instalado, a skill será ativada automaticamente quando o usuário mencionar:

- "ajuste meu currículo"
- "reestruturar os bullets"
- "organizar as experiências profissionais"
- "criar uma narrativa mais forte no CV"

Ou quando o usuário pedir para "transformar bullets em história".

## Estrutura da skill

```
cv-historia-ajuste/
├── SKILL.md          # Estrutura e regras de reestruturação
├── README.md         # Este arquivo
├── scripts/
│   ├── install.sh    # Script de instalação universal
│   └── uninstall.sh  # Script de remoção
└── package.json      # Manifesto do pacote npm
```

## Exemplo

**Antes (6 bullets):**
```markdown
### Ismafer Ferramentas (Set/2025 – Ago/2026)

**Assistente Administrativo (CX, Pós-Vendas)** — Remoto

- Realizei atendimento omnichannel em home office a clientes de marketplaces, com foco em Mercado Livre, tratando reclamações na plataforma e reduzindo o tempo de resposta e de retorno.
- Atendi por chat, WhatsApp, e-mail e ligações, acompanhando o SLA de cada atendimento para garantir agilidade e a satisfação do cliente.
- Utilizei ferramentas de CRM (Gobots, Magis5, Tracken, SMBot e Citel) para acompanhar os casos individualmente, mantendo o sistema atualizado e conduzindo o atendimento de ponta a ponta, até a resolução.
```

**Depois (3 bullets):**
```markdown
### Ismafer Ferramentas (Set/2025 – Ago/2026)

**Assistente Administrativo (CX, Pós-Vendas)** — Remoto

- Fui responsável por realizar atendimento omnichannel em home office a clientes de marketplaces, com foco em Mercado Livre, tratando reclamações na plataforma, acompanhando o SLA de cada atendimento e mantendo contato com o setor de expedição para buscar a resolução mais ágil possível.
- Utilizando ferramentas de CRM (Gobots, Magis5, Tracken, SMBot e Citel) para acompanhar os casos individualmente, mantendo o sistema atualizado e conduzindo o atendimento de ponta a ponta, até a resolução, além de realizar análise crítica do CRM utilizado pela empresa até a conclusão da migração.
- Consegui reduzir o tempo de resposta e de retorno, otimizando o acompanhamento individualizado de cada cliente e agilizando as demandas da equipe, com foco na satisfação do cliente.
```

## licença

MIT