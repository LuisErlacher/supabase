#!/bin/bash

# Deploy do Supabase via ArgoCD
# Este script aplica os arquivos necessários para configurar o ArgoCD

set -e

echo "🚀 Iniciando deploy do Supabase via ArgoCD..."

# Verificar se kubectl está disponível
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl não encontrado. Instale o kubectl primeiro."
    exit 1
fi

# Verificar se o namespace argocd existe
if ! kubectl get namespace argocd &> /dev/null; then
    echo "❌ Namespace 'argocd' não encontrado. Instale o ArgoCD primeiro."
    exit 1
fi

echo "📦 Aplicando secret do repositório..."
kubectl apply -f ci/argocd-repository-secret.yaml

echo "⏳ Aguardando secret ser processado..."
sleep 5

echo "🔧 Aplicando Application do Supabase..."
kubectl apply -f ci/supabase-application.yaml

echo "✅ Deploy configurado com sucesso!"
echo ""
echo "📋 Para verificar o status:"
echo "   kubectl get applications -n argocd"
echo ""
echo "🌐 Para acessar via ArgoCD UI:"
echo "   - Encontre a Application 'supabase-digilife'"
echo "   - Clique em 'Sync' se necessário"
echo ""
echo "🔍 Para debug:"
echo "   kubectl describe application supabase-digilife -n argocd"
echo "   kubectl logs deployment/argocd-application-controller -n argocd --tail=50"