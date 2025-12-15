FROM ai-base:1

USER root

# Install Gemini CLI via npm
RUN npm install -g @google/gemini-cli

# Drop privileges
USER ai

ENTRYPOINT ["gemini"]

