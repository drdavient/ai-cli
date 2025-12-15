# ai-cli

Docker images for running LLM CLIs in isolated, reproducible environments.

## Purpose

- Prevent accidental modification of the host filesystem
- Keep AI tooling versioned and auditable
- Separate AI runtime from project-specific policy and mounts

## Planned CLIs

- [ ] Gemini CLI
- [ ] Claude Code
- [ ] OpenAI Codex

## Principles

- Non-root containers
- No host home directory access
- Explicit read/write mounts
- No secrets baked into images
