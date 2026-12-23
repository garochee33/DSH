# Sovereign Gate

Run the gate at the end of a session, before a push and before a deploy.

```bash
pnpm gate                    # standard gate
pnpm gate -- --pre-deploy    # adds builds
pnpm gate -- --full          # everything
```

| Phase | What it checks |
|-------|----------------|
| Node health | `scripts/dome-check.sh` |
| Git state | No uncommitted work |
| Code quality | TypeScript, Python imports, lint |
| Secrets | Gitleaks scan |
| Indexes | The main `.md` files exist and are fresh |
| Builds | `pnpm build` (pre-deploy and full only) |
| KB and data | SQLite present, ChromaDB populated |

`.githooks/pre-push` separately scans every push for secrets and runs
`scripts/public_boundary.py`. Enable it with `git config core.hooksPath .githooks`.

If the gate fails, fix the failed items before pushing. Warnings are advisory.
