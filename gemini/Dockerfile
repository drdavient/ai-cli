FROM ai-base:1

USER root

# Download installer explicitly
RUN curl -fsSL https://geminicli.com/install.sh -o /tmp/install.sh

# Show the installer so we know what it is doing
RUN echo "===== GEMINI INSTALL SCRIPT =====" && \
    sed -n '1,200p' /tmp/install.sh && \
    echo "================================"

# Run installer with tracing
RUN bash -x /tmp/install.sh || echo "INSTALLER EXITED NON-ZERO"

# Inspect filesystem after install
RUN echo "===== SEARCH FOR GEMINI =====" && \
    find / -type f -name "gemini*" 2>/dev/null || true

# Inspect common bin locations
RUN echo "===== BIN DIRECTORIES =====" && \
    ls -la /usr/local/bin || true && \
    ls -la /home || true && \
    ls -la /root || true

USER ai

ENV PATH="/usr/local/bin:/home/ai/.local/bin:${PATH}"

ENTRYPOINT ["sh"]
