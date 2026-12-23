# DSH Skill Registry

Canonical source: `kb/skills/*.md`, plus `kb/skills/<name>/SKILL.md` packages.

Validate this table against the files with `python3 scripts/sync-dome-skills.py --check-only`.

---

## Canonical Skill Docs (kb/skills/)

| Skill | Path | Description |
|-------|------|-------------|
| `algorithms` | `kb/skills/algorithms.md` | Algorithm design and analysis |
| `cognitive` | `kb/skills/cognitive.md` | Cognitive architecture patterns |
| `compute` | `kb/skills/compute.md` | Compute orchestration, QuantumDome, sim engines |
| `frequency` | `kb/skills/frequency.md` | Frequency analysis, signal processing |
| `math` | `kb/skills/math.md` | Mathematical foundations |
| `skill-creator` | `kb/skills/skill-creator.md` | Meta-skill for creating new skills |
| `visual-storytelling` | `kb/skills/visual-storytelling.md` | Visual storytelling for scroll-driven web pages |
| `ai-sdk` | `kb/skills/ai-sdk.md` | Vercel AI SDK |
| `api-gateway-designer` | `kb/skills/api-gateway-designer.md` | API Design |
| `ci-cd-architect` | `kb/skills/ci-cd-architect.md` | CI/CD Pipeline Design |
| `cloudflare-deploy` | `kb/skills/cloudflare-deploy.md` | Cloudflare Deployment |
| `database-optimizer` | `kb/skills/database-optimizer.md` | PostgreSQL + Drizzle ORM |
| `deep-research` | `kb/skills/deep-research.md` | Multi-Source Research Synthesis |
| `dependency-manager` | `kb/skills/dependency-manager.md` | Dependency Management |
| `documentation-generator` | `kb/skills/documentation-generator.md` | Auto Documentation |
| `docx` | `kb/skills/docx.md` | Word Document Generation |
| `fastapi` | `kb/skills/fastapi.md` | Python API Development |
| `fractals` | `kb/skills/fractals.md` | Fractals |
| `github` | `kb/skills/github.md` | GitHub Repository Management |
| `imagegen` | `kb/skills/imagegen.md` | AI Image Generation |
| `jupyter-notebook` | `kb/skills/jupyter-notebook.md` | Notebook Scaffolding |
| `latex-tectonic` | `kb/skills/latex-tectonic.md` | LaTeX Compilation |
| `migration-specialist` | `kb/skills/migration-specialist.md` | Database Migrations |
| `neon-postgres` | `kb/skills/neon-postgres.md` | Serverless Postgres |
| `nextjs` | `kb/skills/nextjs.md` | Next.js App Router |
| `pandoc` | `kb/skills/pandoc.md` | Universal Document Conversion |
| `pdf` | `kb/skills/pdf.md` | PDF Generation & Extraction |
| `performance-tuner` | `kb/skills/performance-tuner.md` | Performance Optimization |
| `playwright` | `kb/skills/playwright.md` | Browser Automation |
| `pptx` | `kb/skills/pptx.md` | PowerPoint Presentations |
| `react-best-practices` | `kb/skills/react-best-practices.md` | React Performance |
| `refactoring-engineer` | `kb/skills/refactoring-engineer.md` | Code Refactoring |
| `screenshot` | `kb/skills/screenshot.md` | Desktop Screen Capture |
| `security-best-practices` | `kb/skills/security-best-practices.md` | Secure Coding Review |
| `security-threat-model` | `kb/skills/security-threat-model.md` | Threat Modeling |
| `shadcn` | `kb/skills/shadcn.md` | Component Library |
| `speech` | `kb/skills/speech.md` | Text-to-Speech |
| `stripe-best-practices` | `kb/skills/stripe-best-practices.md` | Payments Integration |
| `testing-strategist` | `kb/skills/testing-strategist.md` | Test Strategy |
| `transcribe` | `kb/skills/transcribe.md` | Audio Transcription |
| `xlsx` | `kb/skills/xlsx.md` | Excel Spreadsheets |

---

## Agent Skill Implementations (agents/skills/)

| Skill | File | Description |
|-------|------|-------------|
| `algorithms` | `agents/skills/algorithms.py` | Algorithm skill implementation |
| `cognitive` | `agents/skills/cognitive.py` | Cognitive skill implementation |
| `compute` | `agents/skills/compute.py` | Compute skill implementation |
| `math` | `agents/skills/math.py` | Math skill implementation |

---

## Workstation Utility Skills (agents/skills/ — added 2026-05-24)

File generation, automation, security, and research skills that turn DSH into a full sovereign workstation.

### File Generation

| Skill | Path | Description |
|-------|------|-------------|
| `docx` | `agents/skills/docx/SKILL.md` | Create/edit Word documents via python-docx |
| `pdf` | `agents/skills/pdf/SKILL.md` | Create/read PDFs via reportlab + pdfplumber |
| `pptx` | `agents/skills/pptx/SKILL.md` | Create/edit PowerPoint presentations |
| `xlsx` | `agents/skills/xlsx/SKILL.md` | Create/edit Excel spreadsheets via openpyxl |
| `pandoc` | `agents/skills/pandoc/SKILL.md` | Universal document conversion (md↔docx↔html↔pdf↔epub↔pptx) |
| `latex-tectonic` | `agents/skills/latex-tectonic/SKILL.md` | Compile LaTeX/TeX with Tectonic |
| `imagegen` | `agents/skills/imagegen/SKILL.md` | AI image generation via OpenAI API |
| `speech` | `agents/skills/speech/SKILL.md` | Text-to-speech via OpenAI Audio API |
| `transcribe` | `agents/skills/transcribe/SKILL.md` | Audio-to-text transcription with diarization |
| `jupyter-notebook` | `agents/skills/jupyter-notebook/SKILL.md` | Scaffold/edit Jupyter notebooks (.ipynb) |

### Automation & DevOps

| Skill | Path | Description |
|-------|------|-------------|
| `playwright` | `agents/skills/playwright/SKILL.md` | Browser automation (navigation, forms, screenshots, data extraction) |
| `screenshot` | `agents/skills/screenshot/SKILL.md` | OS-level desktop/window screen capture |
| `github` | `agents/skills/github/SKILL.md` | GitHub repo management (PRs, issues, Actions, releases) |
| `ci-cd-architect` | `agents/skills/ci-cd-architect/SKILL.md` | CI/CD pipeline design, GitHub Actions, deployment automation |

### Security

| Skill | Path | Description |
|-------|------|-------------|
| `security-threat-model` | `agents/skills/security-threat-model/SKILL.md` | Repository-grounded threat modeling |
| `security-best-practices` | `agents/skills/security-best-practices/SKILL.md` | Language-specific secure coding review |

### Research & Meta

| Skill | Path | Description |
|-------|------|-------------|
| `deep-research` | `agents/skills/deep-research/SKILL.md` | Deep multi-source research synthesis |

**Dependency installer:** `scripts/install-format-deps.sh` (cross-platform macOS/Linux)

---

## Developer Productivity Skills (agents/skills/ — added 2026-05-25)

Full-stack development, infrastructure, quality engineering, and monetization skills.

### Frameworks & Full-Stack

| Skill | Path | Description |
|-------|------|-------------|
| `nextjs` | `agents/skills/nextjs/SKILL.md` | Next.js App Router — SSR, Server Components, routing, deployment |
| `fastapi` | `agents/skills/fastapi/SKILL.md` | Python API development with Pydantic models |
| `ai-sdk` | `agents/skills/ai-sdk/SKILL.md` | Vercel AI SDK — chat, streaming, tool calling, any LLM |
| `react-best-practices` | `agents/skills/react-best-practices/SKILL.md` | React/Next.js performance optimization |
| `shadcn` | `agents/skills/shadcn/SKILL.md` | Component library — CLI, theming, Tailwind CSS |

### Data & Infrastructure

| Skill | Path | Description |
|-------|------|-------------|
| `database-optimizer` | `agents/skills/database-optimizer/SKILL.md` | PostgreSQL + Drizzle ORM query tuning, indexing |
| `neon-postgres` | `agents/skills/neon-postgres/SKILL.md` | Serverless Postgres (Neon) |
| `migration-specialist` | `agents/skills/migration-specialist/SKILL.md` | Schema evolution, zero-downtime deploys |
| `cloudflare-deploy` | `agents/skills/cloudflare-deploy/SKILL.md` | Deploy Workers, Pages, KV, D1, R2 |
| `api-gateway-designer` | `agents/skills/api-gateway-designer/SKILL.md` | REST/GraphQL/WebSocket endpoint design |

### Engineering Quality

| Skill | Path | Description |
|-------|------|-------------|
| `testing-strategist` | `agents/skills/testing-strategist/SKILL.md` | Unit/integration/E2E test strategy |
| `refactoring-engineer` | `agents/skills/refactoring-engineer/SKILL.md` | Technical debt reduction, modernization |
| `performance-tuner` | `agents/skills/performance-tuner/SKILL.md` | Profiling, caching, bundle optimization |
| `dependency-manager` | `agents/skills/dependency-manager/SKILL.md` | Vulnerability scanning, license compliance |
| `documentation-generator` | `agents/skills/documentation-generator/SKILL.md` | Auto-generate API docs, READMEs |

### Monetization

| Skill | Path | Description |
|-------|------|-------------|
| `stripe-best-practices` | `agents/skills/stripe-best-practices/SKILL.md` | Payments, subscriptions, Connect platforms |
