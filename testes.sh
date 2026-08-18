#!/bin/bash

# 🧪 SCRIPT DE TESTES - Tratamento de Erros no Spring Boot

echo "=================================================="
echo "🧪 TESTANDO O TRATAMENTO DE ERROS"
echo "=================================================="
echo ""

# Cores para output
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# URL base
BASE_URL="http://localhost:8081"

echo -e "${BLUE}[1] INICIANDO TESTES...${NC}"
echo ""

# Teste 1: Editar tarefa inexistente
echo -e "${YELLOW}[TESTE 1] Editar tarefa inexistente${NC}"
echo "URL: $BASE_URL/edit/9999"
echo "Esperado: Página personalizada com mensagem de erro"
echo "Comando: curl -s $BASE_URL/edit/9999 | grep -q 'not-found' && echo 'OK' || echo 'FALHOU'"
echo ""

# Teste 2: Deletar tarefa inexistente
echo -e "${YELLOW}[TESTE 2] Deletar tarefa inexistente${NC}"
echo "URL: $BASE_URL/delete/8888"
echo "Esperado: Página personalizada com mensagem de erro"
echo "Comando: curl -s $BASE_URL/delete/8888 | grep -q 'not-found' && echo 'OK' || echo 'FALHOU'"
echo ""

# Teste 3: Rota inválida
echo -e "${YELLOW}[TESTE 3] Acessar rota inválida (404)${NC}"
echo "URL: $BASE_URL/qualquercoisa"
echo "Esperado: Página 404 personalizada roxo/violeta"
echo "Comando: curl -s $BASE_URL/qualquercoisa | grep -q 'Página não encontrada' && echo 'OK' || echo 'FALHOU'"
echo ""

# Teste 4: Listar tarefas (deve funcionar)
echo -e "${YELLOW}[TESTE 4] Listar tarefas (deve estar online)${NC}"
echo "URL: $BASE_URL/"
echo "Esperado: Página de lista com design melhorado"
echo "Comando: curl -s $BASE_URL/ | grep -q 'Minha Lista de Tarefas' && echo 'OK' || echo 'FALHOU'"
echo ""

echo -e "${GREEN}=================================================="
echo "✅ TESTES PREPARADOS!"
echo "==================================================${NC}"
echo ""
echo "🌐 ACESSE NO NAVEGADOR:"
echo "   Homepage: $BASE_URL/"
echo "   Edit inexistente: $BASE_URL/edit/9999"
echo "   Delete inexistente: $BASE_URL/delete/9999"
echo "   Rota inválida: $BASE_URL/qualquercoisa"
echo ""
