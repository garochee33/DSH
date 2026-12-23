# DSH Compute

Infrastructure and compute-environment definitions for everything running
inside DSH.

## QuantumDome

| Path | Purpose |
|------|---------|
| `quantum_dome/` | Resource monitor, scheduler, pool, `memory.py` (RAM/MPS pressure), profiler |

## Claude / bootstrap

| File | Purpose |
|------|---------|
| `claude-env.md` | Spec for the Claude (Anthropic) compute environment |
| `requirements.txt` | Pinned Python deps shared by the root `.venv` |
| `bootstrap-claude.sh` | Idempotent install + register script |

## Running

```bash
cd ~/DSH
bash compute/bootstrap-claude.sh
```

After bootstrap, Claude's entrypoint is `agents/claude/runner.py`.
