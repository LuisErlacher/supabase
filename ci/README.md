# ArgoCD Deploy Configuration

Este diretório contém os arquivos necessários para configurar o deploy do Supabase via ArgoCD.

## Arquivos

### 1. `argocd-repository-secret.yaml`
Configura o acesso ao repositório GitLab usando Personal Access Token.

### 2. `supabase-application.yaml`
Define a Application do ArgoCD para deploy do Supabase.

## Como usar

### 1. Aplicar o Secret do Repositório
```bash
kubectl apply -f ci/argocd-repository-secret.yaml
```

### 2. Aplicar a Application
```bash
kubectl apply -f ci/supabase-application.yaml
```

### 3. Verificar o Deploy
```bash
# Via kubectl
kubectl get applications -n argocd

# Via ArgoCD CLI
argocd app list

# Via UI
# Acesse a interface do ArgoCD
```

## Troubleshooting

### Verificar se o repositório foi configurado
```bash
kubectl get secrets -n argocd -l argocd.argoproj.io/secret-type=repository
```

### Verificar logs da Application
```bash
kubectl logs deployment/argocd-application-controller -n argocd --tail=50
```

### Verificar status da Application
```bash
argocd app get supabase-digilife
```

## Configurações

- **Namespace de destino**: `unlkd`
- **Chart Path**: `supabase-kubernetes/charts/supabase`
- **Values File**: `values.yaml`
- **Repository**: `https://git.unlkd.co/digiworker/supabase.git`

## Credenciais

As credenciais estão configuradas no `values.yaml` do chart Helm:
- JWT Keys para autenticação
- MinIO externo para storage
- PostgreSQL na porta 54322
- Dashboard com credenciais configuradas