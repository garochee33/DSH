# DSH (public) — Phase 1 and Phase 2

**Phase 1 — this repository.** A sovereign local lab: Ollama/MLX, the agents API,
Chroma ingest and compute helpers. It runs without any Trinity Consortium service.

- Real `.env` files never ship, only `.env.example` and `.env.template`.
- `.gitignore` keeps `.env`, `db/`, `models/`, logs, keys and machine-local state out of git.
- `config/public-forbidden-paths.txt` lists paths that must not be tracked here.

**Phase 2 — optional, by subscription.** Trinity Consortium issues the credentials
and the activation material. None of it is part of this repository.

**Before every push**

```bash
python3 scripts/public_boundary.py
bash scripts/public-safety-check.sh --source . --strict-paths
```
