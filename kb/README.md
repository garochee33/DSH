# DSH Knowledge Base

| Path | Contents |
|------|----------|
| `skills/` | Skill notes; `skills/INDEX.md` is the registry |
| `claude/` | Notes and skills for the Claude agent |
| `grok/` | Notes for the Grok agent |
| `research/` | Public research notes |

## Querying

```python
from agents.core.rag import RAGPipeline
rag = RAGPipeline(namespace="dome-kb")
results = rag.query("your question here", n_results=5)
```

## Adding files

1. Put `.md`, `.txt`, `.py`, `.ts` or `.json` files anywhere under `kb/`.
2. Run `python3 scripts/ingest.py` to index them.
3. For a new skill, add a row to `kb/skills/INDEX.md`.

Everything tracked here is public. Keep private notes outside the repository.
