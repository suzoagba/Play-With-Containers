FROM debian:12-slim
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y curl gnupg apt-transport-https ca-certificates --no-install-recommends && \
    curl -fsSL https://packagecloud.io/rabbitmq/rabbitmq-server/gpgkey | gpg --dearmor > /usr/share/keyrings/rabbitmq.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/rabbitmq.gpg] https://packagecloud.io/rabbitmq/rabbitmq-server/debian/ bookworm main" > /etc/apt/sources.list.d/rabbitmq.list && \
    apt-get update && apt-get install -y rabbitmq-server --no-install-recommends && \
    apt-get purge -y curl gnupg && rm -rf /var/lib/apt/lists/*
EXPOSE 5672 15672
HEALTHCHECK --interval=30s --timeout=5s --retries=5 CMD rabbitmq-diagnostics ping || exit 1
CMD ["rabbitmq-server"]
