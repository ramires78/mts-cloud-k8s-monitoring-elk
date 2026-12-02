#!/bin/bash
set -eu
# Качаю промитеус под наши виртуалки
docker pull --platform linux/amd64 quay.io/prometheus/prometheus:v3.16.0
# Даю образу адрес нашего хранилища в МТС
docker tag \
  quay.io/prometheus/prometheus:v3.16.0 \
  registry.mwsapis.ru/my-project/containers/prometheus:v3.16.0
# Заливаю образ в МТС
docker push registry.mwsapis.ru/my-project/containers/prometheus:v3.16.0
# Качаю графану под наши виртуалки
docker pull --platform linux/amd64 grafana/grafana:13.3.2
# Привязываем образ к нашему хранилищу в МТС
docker tag \
  grafana/grafana:13.3.2 \
  registry.mwsapis.ru/my-project/containers/grafana:13.3.2
# Заливаю графану в МТС
docker push registry.mwsapis.ru/my-project/containers/grafana:13.3.2
# Качаю эластик под наши виртуалки
docker pull --platform linux/amd64 docker.elastic.co/elasticsearch/elasticsearch:9.5.6
# Даю образу адрес нашего хранилища в МТС
docker tag \
  docker.elastic.co/elasticsearch/elasticsearch:9.5.6 \
  registry.mwsapis.ru/my-project/containers/elasticsearch:9.5.6
# Заливаю эластик в МТС
docker push registry.mwsapis.ru/my-project/containers/elasticsearch:9.5.6
# качаю логсташ под наши виртуалки
docker pull --platform linux/amd64 docker.elastic.co/logstash/logstash:9.5.6
# даю образу адрес в мтс
docker tag \
  docker.elastic.co/logstash/logstash:9.5.6 \
  registry.mwsapis.ru/my-project/containers/logstash:9.5.6
# заливаю логсташ в мтс
docker push registry.mwsapis.ru/my-project/containers/logstash:9.5.6
# качаю кибану под наши виртуалки
docker pull --platform linux/amd64 docker.elastic.co/kibana/kibana:9.5.6
# даю образу адрес в мтс
docker tag \
  docker.elastic.co/kibana/kibana:9.5.6 \
  registry.mwsapis.ru/my-project/containers/kibana:9.5.6
# заливаю кибану в мтс
docker push registry.mwsapis.ru/my-project/containers/kibana:9.5.6
# Качаю флюент бит он будет собирать логи со всех нод
docker pull --platform linux/amd64 cr.fluentbit.io/fluent/fluent-bit:5.2.1
# Даю образу адрес нашего хранилища в мтс
docker tag \
  cr.fluentbit.io/fluent/fluent-bit:5.2.1 \
  registry.mwsapis.ru/my-project/containers/fluent-bit:5.2.1
# Заливаю флюент бит в мтс
docker push registry.mwsapis.ru/my-project/containers/fluent-bit:5.2.1
