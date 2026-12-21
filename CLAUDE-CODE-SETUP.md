# Claude Code with free OpenRouter models

This repository includes a GitHub Codespaces setup for running Claude Code through OpenRouter.

## One-time setup

1. Create an account at https://openrouter.ai/ and open https://openrouter.ai/settings/keys.
2. Create an API key. Choose a model marked `:free` in OpenRouter's model list. Free-model availability and rate limits can change.
3. In GitHub, open **Settings → Secrets and variables → Codespaces**.
4. Create a secret named `OPENROUTER_API_KEY` and paste your key as its value. Grant access to this repository if GitHub asks.
5. Open this repository and choose **Code → Codespaces → Create codespace on main**.
6. Wait for the container setup to finish. In the terminal, run:

   ```bash
   bash scripts/claude-openrouter.sh
   ```

7. Inside Claude Code, use `/status` to check that the Anthropic base URL is `https://openrouter.ai/api`.

## Important

- The key is a private GitHub Codespaces secret. Never put it in a committed file, website JavaScript, or chat message.
- This connects Claude Code to OpenRouter's compatible API. It does **not** provide free Claude/Anthropic model usage.
- Select a free model in OpenRouter that is compatible with Claude Code's tool use. Not every model supports every Claude Code feature.
- OpenRouter free models have provider-specific rate limits and may be unavailable at times.
- This setup uses GitHub Codespaces, which may have usage limits. Check your GitHub billing/usage page before starting a codespace.
