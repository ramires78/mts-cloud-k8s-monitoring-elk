#!/bin/bash

set -eu

# Указываю где находится мое хранилище образов
REGISTRY="registry.mwsapis.ru/my-project/containers"
REGISTRY_ID="registry/projects/my-project/registries/containers"

# Получаю список оставшихся репозиториев
REPOSITORIES=$(mws registry repository list \
  --registry containers --format json | jq -r '.items[].metadata.name')

# Перебираю все репозитории
for REPO in $REPOSITORIES; do

  # Получаю список тегов образов
  TAGS=$(oras repo tags "$REGISTRY/$REPO")

  # Удаляю образы из репозитория
  for TAG in $TAGS; do
    oras manifest delete --force "$REGISTRY/$REPO:$TAG"
  done

  # Удаляю пустой репозиторий
  mws registry repository delete \
    "$REGISTRY_ID/repositories/$REPO" \
    --registry containers --no-input

done

# Удаляю пустое хранилище образов
mws registry registry delete "$REGISTRY_ID" --no-input
