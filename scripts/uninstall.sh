#!/bin/bash

# Script de remoção para cv-historia-ajuste

set -e

SKILL_NAME="cv_historia_ajuste"

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_usage() {
    echo "Uso: $0 [opções]"
    echo ""
    echo "Opções:"
    echo "  --global    Remove a instalação global"
    echo "  --local     Remove a instalação local"
    echo "  --help      Mostra esta ajuda"
    echo ""
    echo "Se nenhum option for fornecido, a remoção será interativa"
}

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

# Remove a instalação
if [ "$mode" = "local" ] || [ "$mode" = "global" ]; then
    if [ "$mode" = "local" ]; then
        target_path="$(pwd)/.claude/skills/$SKILL_NAME"
    else
        target_path="$HOME/.claude/skills/$SKILL_NAME"
    fi
    
    if [ -d "$target_path" ]; then
        rm -rf "$target_path"
        echo -e "${GREEN}✓ Removido: $target_path${NC}"
    else
        echo "Não está instalado: $target_path"
    fi
else
    # Modo interativo
    echo -e "${GREEN}Removendo $SKILL_NAME${NC}"
    echo ""
    echo "Onde está instalado?"
    echo "  1 - Global (todos os projetos)"
    echo "  2 - Local (este projeto)"
    echo ""
    read -p "Escolha [1/2]: " choice
    
    case $choice in
        1)
            target_path="$HOME/.claude/skills/$SKILL_NAME"
            if [ -d "$target_path" ]; then
                rm -rf "$target_path"
                echo -e "${GREEN}✓ Removido: $target_path${NC}"
            else
                echo "Não está instalado: $target_path"
            fi
            ;;
        2)
            target_path="$(pwd)/.claude/skills/$SKILL_NAME"
            if [ -d "$target_path" ]; then
                rm -rf "$target_path"
                echo -e "${GREEN}✓ Removido: $target_path${NC}"
            else
                echo "Não está instalado: $target_path"
            fi
            ;;
        *)
            echo "Opção inválida"
            exit 1
            ;;
    esac
fi

echo ""
echo -e "${GREEN}✓ Remoção concluída!${NC}"