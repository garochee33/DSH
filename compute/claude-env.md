# Claude Compute Environment

Specification for the local Python environment that Claude (via the
Claude Agent SDK) runs in when invoked from inside DSH.

---

## Runtime

- **Python:** 3.14 (pinned by `DSH/.python-version`)
- **Venv:** `DSH/.venv` (root) — shared with the rest of DSH
- **Node:** 22 (pinned by `.nvmrc`, needed for the `pptxgenjs` slide path)
- **OS:** macOS (Apple Silicon, MPS-capable) · Linux sandbox for Bash tool

## Install

```bash
cd ~/DSH
source .venv/bin/activate
pip install -r compute/requirements.txt

# Optional: Node toolchain for pptxgenjs-based presentation path
nvm use
pnpm install
```

A one-shot bootstrap is provided:

```bash
bash compute/bootstrap-claude.sh
```

## Environment variables

Copy `.env.example` → `.env` at the repo root (never commit `.env`).

| Variable | Purpose |
|----------|---------|
| `ANTHROPIC_API_KEY` | Required. Use `pass dome/anthropic-key` (GPG-encrypted) and export at shell time. |
| `ANTHROPIC_MODEL`   | Default: `claude-opus-4-6`. Override per-run. |
| `CLAUDE_AGENT_WORKDIR` | Absolute path Claude treats as its workspace. Default: `DSH/`. |
| `CLAUDE_AGENT_SKILL_DIR` | Path to mirror skill bundles. Default: `DSH/kb/claude/skills`. |

## Compute profile

Run `python3 scripts/machine-probe.py` for the profile of the current machine.

For PyTorch workloads use the MPS backend (see `MANUAL.md § 5`).

## Smoke test

After install, run:

```bash
python agents/claude/runner.py --prompt "Say hello and list your top 3 skills."
```

Expected: a 3-5 sentence response and a zero exit code.
