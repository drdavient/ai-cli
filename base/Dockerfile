FROM debian:12-slim

FROM debian:12-slim

# System deps
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js 20 (official)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Non-root user
RUN useradd -m ai
USER ai

WORKDIR /workspace

