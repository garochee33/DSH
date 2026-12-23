# Grok Agent

DSH works with xAI's Grok models in two ways:

- **Grok Build CLI**, installed separately: `npm install -g @xai-official/grok`, then `grok login`.
- **The `grok` agent** in `agents/core/registry.py`, which uses the model named in `XAI_MODEL`.

The CLI brings its own skills, personas and shell completions, so none of them are copied here.

| Path | Contents |
|------|----------|
| `agent.yaml` | Agent manifest |
| `docs/user-guide/` | Grok Build user guide, copied unmodified from the public source |
| `docs/UPSTREAM.md` | Source, commit and licence of that copy |
