#!/bin/bash

set -eu

# Делаю хранилище для образов в МТС
mws registry registry create \
  registry/projects/my-project/registries/containers \
  --no-input

# Делаю отдельные места для каждой проги
mws registry repository create \
  registry/projects/my-project/registries/containers/repositories/prometheus \
  --registry containers --no-input

mws registry repository create \
  registry/projects/my-project/registries/containers/repositories/grafana \
  --registry containers --no-input

mws registry repository create \
  registry/projects/my-project/registries/containers/repositories/elasticsearch \
  --registry containers --no-input

mws registry repository create \
  registry/projects/my-project/registries/containers/repositories/logstash \
  --registry containers --no-input

mws registry repository create \
  registry/projects/my-project/registries/containers/repositories/kibana \
  --registry containers --no-input

# Создаю место для флюент бита он будет собирать логи из кубера и отправлять их в логсташ
mws registry repository create registry/projects/my-project/registries/containers/repositories/fluent-bit --registry containers --no-input

# Подключаю докер к МТС
mws registry configure-docker --no-input
