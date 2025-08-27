FROM alpine:3.21

RUN apk add --no-cache tinyproxy bash

# Создаём папку для логов
RUN mkdir -p /var/log/tinyproxy

# Копируем конфиг в рабочую папку контейнера
COPY tinyproxy.conf.template /app/tinyproxy.conf.template

# Стартовая команда
CMD /bin/sh -c "sed -e 's/PORT/$PORT/' \
                 -e 's/ENV_USER/$PROXY_USER/' \
                 -e 's/ENV_PASS/$PROXY_PASS/' \
                 /app/tinyproxy.conf.template > /tmp/tinyproxy.conf && \
                 tinyproxy -c /tmp/tinyproxy.conf -d"

