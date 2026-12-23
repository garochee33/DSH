# Cursor Agent

Real cursor-agent runner inside DSH. Shells out to the local `cursor-agent` CLI.

## Setup

- Install the `cursor-agent` CLI and sign in with `cursor-agent login`
- Auth: macOS Keychain — `cursor-access-token` + `cursor-refresh-token` (auto-discovered)
- Optional override: `CURSOR_API_KEY` env

## Usage

```bash
# Full mode (write + shell tools)
python agents/cursor/runner.py --prompt "Add a typecheck script to package.json"

# Plan mode (read-only)
python agents/cursor/runner.py --prompt "Plan the refactor of src/index.ts" --mode plan

# Ask mode (Q&A only)
python agents/cursor/runner.py --prompt "Explain how src/index.ts works" --mode ask

# Working directory override
```

## Output formats

| Format | Use case |
|---|---|
| `json` (default) | Programmatic — extracts assistant text |
| `text` | Human-readable raw output |
| `stream-json` | Stream of partial JSON deltas (advanced) |

## Modes

| Mode | Tool access |
|---|---|
| `full` (default) | Read + write + shell |
| `plan` | Read-only; produces a plan, no edits |
| `ask` | Q&A only |

## Programmatic use

```python
from pathlib import Path

from agents.cursor import CursorRunner, run

# One-shot
text = run("Explain agents/core/orchestrator.py")

# Reusable
plan_text = runner.run("Refactor src/index.ts")
```

## Constraints

- Never bypass git hooks (cursor-agent honors repo hooks)
- Never commit secrets (auth lives in Keychain only)
- Refuses: malware, WMD, CSAM (per agent.yaml)
