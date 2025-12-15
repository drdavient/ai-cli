FROM debian:12-slim

# Core system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    git \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Non-root user
RUN useradd -m ai
USER ai

WORKDIR /workspace
