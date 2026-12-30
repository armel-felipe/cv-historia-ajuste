#!/bin/bash

# Script de instalação universal para cv-historia-ajuste
# Detecta automaticamente o harness e instala no local correto

set -e

SKILL_NAME="cv_historia_ajuste"
SKILL_SOURCE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/skills/$SKILL_NAME"

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_usage() {
    echo "Uso: $0 [opções]"
    echo ""
    echo "Opções:"
    echo "  --global    Instala globalmente (todos os projetos)"
    echo "  --local     Instala localmente (apenas este projeto)"
    echo "  --help      Mostra esta ajuda"
    echo ""
    echo "Se nenhum option for fornecido, a instalação será interativa"
}

# Detecta o harness e o diretório de instalação
detect_harness() {
    local harness=""
    local install_path=""
    
    # Verifica variáveis de ambiente primeiro
    if [ -n "$CLAUDE_SKILLS_DIR" ]; then
        harness="Claude Code"
        install_path="$CLAUDE_SKILLS_DIR"
    elif [ -n "$OPENCODE_CONFIG_DIR" ]; then
        harness="OpenCode"
        install_path="$OPENCODE_CONFIG_DIR"
    elif [ -n "$HERMES_HOME" ]; then
        harness="Hermes"
        install_path="$HERMES_HOME"
    fi
    
    # Se não encontrou por variável, tenta detectar pelo ambiente
    if [ -z "$harness" ]; then
        # Testa Claude Code
        if command -v claude &>/dev/null || [ -d "$HOME/.claude" ]; then
            harness="Claude Code"
            install_path="$HOME/.claude/skills"
        fi
        
        # Testa OpenCode
        if [ -z "$harness" ] && command -v opencode &>/dev/null; then
            harness="OpenCode"
            install_path="$HOME/.config/opencode/skills"
        fi
        
        # Testa Hermes
        if [ -z "$harness" ]; then
            if [ -n "$HERMES_HOME" ]; then
                harness="Hermes"
                install_path="$HERMES_HOME"
            fi
        fi
    fi
    
    # Se ainda não encontrou, pergunta ao usuário
    if [ -z "$harness" ]; then
        echo "Não foi possível detectar o harness automaticamente."
        echo ""
        echo "Onde você quer instalar?"
        echo "  1 - Global (todos os projetos)"
        echo "  2 - Local (este projeto)"
        echo ""
        read -p "Escolha [1/2]: " choice
        
        case $choice in
            1) install_path="$HOME/.claude/skills" ;;
            2) install_path="$(pwd)/.claude/skills" ;;
            *) 
                echo "Opção inválida"
                exit 1
                ;;
        esac
    fi
    
    echo "$harness|$install_path"
}

# Copia a skill para o diretório de destino
install_skill() {
    local harness="$1"
    local install_path="$2"
    local target_path="$install_path/$SKILL_NAME"
    
    echo -e "${GREEN}Instalando $SKILL_NAME...${NC}"
    echo "Harness detectado: $harness"
    echo "Destino: $target_path"
    echo ""
    
    # Cria o diretório de destino se não existir
    mkdir -p "$target_path"
    
    # Copia os arquivos da skill (exceto install.sh)
    cp -R "$SKILL_SOURCE/"* "$target_path/"
    
    # Remove o install.sh da cópia (já que é o script que está rodando)
    rm -f "$target_path/install.sh"
    
    # Torna os scripts executáveis
    if [ -d "$target_path/scripts" ]; then
        chmod +x "$target_path/scripts"/*.sh 2>/dev/null || true
    fi
    
    echo ""
    echo -e "${GREEN}✓ Instalado com sucesso!${NC}"
    echo ""
    echo -e "${YELLOW}Próximos passos:${NC}"
    echo "  • Abra o Claude Code ou Codex"
    echo "  • A skill estará disponível automaticamente"
    echo ""
    echo -e "${YELLOW}Para usar a skill:${NC}"
    echo "  Diga simplesmente: \"$SKILL_NAME\""
    echo ""
    echo -e "${YELLOW}Para desinstalar:${NC}"
    echo "  rm -rf ${target_path}"
}

# Função principal
main() {
    local mode=""
    
    # Processa argumentos
    case "${1:-}" in
        --global)
            mode="global"
            ;;
        --local)
            mode="local"
            ;;
        --help)
            print_usage
            exit 0
            ;;
        "")
            # Modo interativo
            ;;
        *)
            echo "Opção inválida: $1"
            print_usage
            exit 1
            ;;
    esac
    
    # Detecta harness e solicita modo (se não fornecido)
    if [ -z "$mode" ]; then
        echo -e "${GREEN}Instalador de $SKILL_NAME${NC}"
        echo ""
        echo "Onde você quer instalar?"
        echo "  1 - Global (todos os projetos)"
        echo "  2 - Local (este projeto)"
        echo ""
        read -p "Escolha [1/2]: " choice
        
        case $choice in
            1)
                mode="global"
                ;;
            2)
                mode="local"
                ;;
            *)
                echo "Opção inválida"
                exit 1
                ;;
        esac
    fi
    
    # Detecta harness e diretório de instalação
    local harness_path=$(detect_harness)
    local harness=$(echo "$harness_path" | cut -d'|' -f1)
    local install_path=$(echo "$harness_path" | cut -d'|' -f2)
    
    if [ -z "$harness" ]; then
        echo "Não foi possível detectar o harness automaticamente."
        exit 1
    fi
    
    echo ""
    echo -e "${GREEN}Instalando para: $harness${NC}"
    echo ""
    
    # Instala no local ou global, dependendo do modo
    if [ "$mode" = "local" ]; then
        # Instala no diretório do projeto atual
        local project_target="$(pwd)/.claude/skills/$SKILL_NAME"
        mkdir -p "$(dirname "$project_target")"
        mkdir -p "$project_target"
        
        # Copia os arquivos
        cp -R "$SKILL_SOURCE/"* "$project_target/"
        
        # Torna os scripts executáveis
        if [ -d "$project_target/scripts" ]; then
            chmod +x "$project_target/scripts"/*.sh 2>/dev/null || true
        fi
        
        echo -e "${GREEN}✓ Instalado: $project_target${NC}"
        echo ""
        echo -e "${YELLOW}Nota:${NC} Esta instalação é disponível apenas para este projeto."
        echo "       Para usar em qualquer lugar, rode \`./scripts/install.sh --global\`."
    else
        # Instala globalmente
        mkdir -p "$install_path"
        
        # Copia os arquivos
        cp -R "$SKILL_SOURCE/"* "$install_path/"
        
        # Torna os scripts executáveis
        if [ -d "$install_path/scripts" ]; then
            chmod +x "$install_path/scripts"/*.sh 2>/dev/null || true
        fi
        
        echo -e "${GREEN}✓ Instalado: $install_path${NC}"
        echo ""
        echo -e "${YELLOW}Nota:${NC} A skill estará disponível em todos os projetos."
        echo "       Para desinstalar, rode \`./scripts/install.sh --remove\`."
    fi
    
    echo ""
    echo -e "${GREEN}✓ Instalação concluída!${NC}"
    echo ""
    echo -e "${YELLOW}Próximos passos:${NC}"
    echo "  • Abra o Claude Code ou Codex"
    echo "  • A skill estará disponível automaticamente"
    echo ""
    echo -e "${YELLOW}Para usar a skill:${NC}"
    echo "  Diga simplesmente: \"$SKILL_NAME\""
    echo ""
    echo -e "${YELLOW}Para desinstalar:${NC}"
    echo "  rm -rf \$HOME/.claude/skills/$SKILL_NAME (global)"
    echo "  rm -rf .claude/skills (local)"
}

# Executa a função main
main