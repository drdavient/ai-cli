FROM ai-base:1

# Temporarily become root to install Gemini
USER root
RUN curl -fsSL https://geminicli.com/install.sh | bash

# Ensure user-local bin is on PATH
ENV PATH="/home/ai/.local/bin:${PATH}"

# Drop back to non-root
USER ai

ENTRYPOINT ["gemini"]
