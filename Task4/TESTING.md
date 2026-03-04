# Инструкция по тестированию RBAC в Minikube

## Проверка прав пользователей

### security - имеет доступ к secrets и cluster read

```bash
# Тестирование доступа к secrets (должен быть разрешен)
kubectl auth can-i get secrets --as=security
kubectl auth can-i list secrets --as=security

# Тестирование cluster-wide read доступа
kubectl auth can-i get pods --as=security --all-namespaces
kubectl auth can-i get services --as=security --all-namespaces
kubectl auth can-i get configmaps --as=security --all-namespaces
```

### devops - namespace read and write

```bash
# Тестирование read permissions в default namespace
kubectl auth can-i get pods --as=devops -n default
kubectl auth can-i get services --as=devops -n default
kubectl auth can-i get configmaps --as=devops -n default

# Тестирование write permissions в default namespace
kubectl auth can-i create pods --as=devops -n default
kubectl auth can-i delete pods --as=devops -n default
kubectl auth can-i create services --as=devops -n default
```

### developer - namespace read only

```bash
# Тестирование read permissions (должны быть разрешены)
kubectl auth can-i get pods --as=developer -n default
kubectl auth can-i list pods --as=developer -n default
kubectl auth can-i get services --as=developer -n default

# Тестирование write permissions (должны быть отклонены)
kubectl auth can-i create pods --as=developer -n default
kubectl auth can-i delete pods --as=developer -n default
```

### support - namespace read only

```bash
# Тестирование read permissions (должны быть разрешены)
kubectl auth can-i get pods --as=support -n default
kubectl auth can-i list pods --as=support -n default
kubectl auth can-i get services --as=support -n default

# Тестирование write permissions (должны быть отклонены)
kubectl auth can-i create pods --as=support -n default
kubectl auth can-i delete pods --as=support -n default
```

### banalyst - namespace read only

```bash
# Тестирование read permissions (должны быть разрешены)
kubectl auth can-i get pods --as=banalyst -n default
kubectl auth can-i list pods --as=banalyst -n default
kubectl auth can-i get services --as=banalyst -n default

# Тестирование write permissions (должны быть отклонены)
kubectl auth can-i create pods --as=banalyst -n default
kubectl auth can-i delete pods --as=banalyst -n default
```

### product - namespace read only

```bash
# Тестирование read permissions (должны быть разрешены)
kubectl auth can-i get pods --as=product -n default
kubectl auth can-i list pods --as=product -n default
kubectl auth can-i get services --as=product -n default

# Тестирование write permissions (должны быть отклонены)
kubectl auth can-i create pods --as=product -n default
kubectl auth can-i delete pods --as=product -n default
```
