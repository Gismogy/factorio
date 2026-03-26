FROM alpine:latest

RUN apk add --no-cache curl tar xz libstdc++ libgcc

RUN addgroup -g 1000 factorio && \
    adduser -D -u 1000 -G factorio factorio

WORKDIR /factorio

RUN curl -fsSL https://factorio.com/get-download/stable/headless/linux64 \
    -o /tmp/factorio.tar.xz && \
    tar -xJf /tmp/factorio.tar.xz --strip-components=1 -C /factorio && \
    rm /tmp/factorio.tar.xz && \
    chown -R factorio:factorio /factorio

RUN mkdir -p /factorio/saves /factorio/config && \
    cp /factorio/data/server-settings.example.json /factorio/config/server-settings.json && \
    chown -R factorio:factorio /factorio/saves /factorio/config

USER factorio

EXPOSE 34197/udp

ENTRYPOINT ["/factorio/bin/x64/factorio"]
CMD ["--start-server-load-latest", \
     "--server-settings", "/factorio/config/server-settings.json"]
