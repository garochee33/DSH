# Agent Guardrails

Read this before changing anything in this repository, whichever agent you are.

## Golden rule

**Never fix something that breaks something else.** Cross-check every change
against the parts of the repo it affects before you commit.

## Before a change

1. Read this file, `CONTEXT.md` and `README.md`.
2. Check `git status`: know your branch and what is already modified.
3. Run the build: `npx tsc --noEmit` for TypeScript, `python3 -m py_compile` for Python.
4. Run the tests: `python3 -m pytest tests/ -q`.

## After a change

1. The TypeScript check, Python compile and all existing tests still pass.
2. `python3 scripts/public_boundary.py` passes.
3. `bash scripts/public-safety-check.sh --source . --strict-paths` passes.

## This repo is public

- No personal paths, secrets, hostnames or private-network addresses.
- No names, layouts, reports or status of private repositories or servers.
- No client or customer data, including in examples and test prompts.
- A pushed branch is public even if it is never merged.
- `.env` and `.env.local` are never committed and their values are never printed.
