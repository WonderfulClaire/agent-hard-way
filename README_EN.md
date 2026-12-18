# Learn Agent the Hard Way — Chapter-by-Chapter Go Exercises

[简体中文](README.md) · **English**

[![Verify exercises](https://github.com/WonderfulClaire/agent-hard-way/actions/workflows/verify.yml/badge.svg)](https://github.com/WonderfulClaire/agent-hard-way/actions/workflows/verify.yml)
[![Go 1.22+](https://img.shields.io/badge/Go-1.22%2B-00ADD8?logo=go&logoColor=white)](.github/workflows/verify.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-00b7c7.svg)](LICENSE)

![Agent the Hard Way architecture: Core chat, Tools and safety gates, Context and skills, Subagents and post-training bridge](docs/assets/harness-architecture.svg)

> Hand-written Go implementations following [Leihb/learn-agent-the-hard-way](https://github.com/Leihb/learn-agent-the-hard-way), building every chapter from scratch—from a single raw HTTP call to a production-style agent harness.

`agent = LLM + tool use`. Rather than a packaged product, this repository is a step-by-step engineering progression showing how agent capabilities emerge as each mechanism is added. Chapters `ex01`–`ex20` are standalone Go modules verified in CI with `go test`, `go vet`, and `go build`, extending through skill loading, on-demand skill routing, skill write-protection, scoped subagents, and bounded parallel fan-out.

## Highlights

- **Incremental architecture**: Each chapter isolates one new harness mechanism so design trade-offs stay transparent.
- **Safety boundaries**: `read-before-write` enforcement, bash timeouts/output truncation/fixed cwd, `deny/ask/allow` permission gates, and pre-overwrite backup/restore.
- **Context engineering**: JSONL session persistence with crash recovery, token-budget accounting, history compaction at safe user boundaries, layered `.harnessrules`, and cross-session `MEMORY.md`.
- **Reproducible verification**: One local command (`./scripts/verify.sh`) matches GitHub Actions CI.
- **Bridge to Post-Training**: [Agentic Post-Training Bridge](docs/agentic-post-training-bridge.md) maps providers, tool schemas, sessions, context, and memory onto trajectories, verifiers, rewards, and held-out harness evaluation.

## Standalone Project: Verifier-Guided Agentic Training

Includes a self-contained Python project under **[projects/verifier-guided-agentic-training/](projects/verifier-guided-agentic-training/)** connecting the agent harness to a post-training data loop: **Verifier Audit → Hard Trajectory Mining → Replay/Repair → Raw / Filtered / Repaired Data → Paired Held-out Evaluation** (public minimal implementation and protocol only; no private models, server paths, or credentials).

## Curriculum Progress

| Part | Exercise | Mechanism | Status |
|------|----------|-----------|--------|
| Part 0 | ex00 | What is a harness — the model is not the product | Concept |
| Part 1 · Minimal Chat | ex01 | Single API call | Done |
| | ex02 | Streaming output (SSE) | Done |
| | ex03 | Multi-turn conversation (`messages` loop) | Done |
| | ex04 | Provider abstraction (OpenAI + Anthropic protocols) | Done |
| Part 2 · Tools & Safety | ex05 | First tool + full agent loop | Done |
| | ex06 | Tool registry (schema/execution split + read-before-write) | Done |
| | ex07 | Privileged bash tool (timeout, truncation, fixed cwd) | Done |
| | ex08 | Base prompt (soft vs. hard constraints + prompt cache) | Done |
| | ex09 | Permission system (`deny` / `ask` / `allow` gates) | Done |
| | ex10 | Overwrite protection (backup + one-command restore) | Done |
| Part 3 · Memory & Context | ex11 | Session persistence (JSONL append + half-line crash recovery) | Done |
| | ex12 | Context budget (window tracking + estimated/actual tokens + 75% alert) | Done |
| | ex13 | History compaction (`safeSplitIndex` on user boundaries + full rewrite) | Done |
| | ex14 | Layered rule files (`.harnessrules` into system prompt) | Done |
| | ex15 | Cross-session memory (self-managed `MEMORY.md`) | Done |
| Part 4 · Skills | ex16 | Minimal skill loader (`SKILL.md` metadata & body) | Done |
| | ex17 | On-demand skill routing by trigger/description | Done |
| | ex18 | Skill safety boundary (read-only skill directory) | Done |
| Part 5 · Subagents | ex19 | First scoped subagent (explicit task scope + result identity) | Done |
| | ex20 | Bounded parallel fan-out (concurrency limit + context cancellation + merge) | Done |
| Bridge | Docs | Harness → Trajectory → Verifier → SFT / GRPO | Done |

## Quickstart

Requires **Go 1.22+** and an OpenAI-compatible model endpoint (cloud API or local Ollama):

```bash
export OPENAI_BASE_URL=https://api.deepseek.com/v1
export OPENAI_API_KEY=your-api-key
export MODEL=deepseek-v4-flash

cd ex03 && go run .
```

`ex04` also supports the Anthropic Messages protocol via `PROTOCOL=anthropic`, `ANTHROPIC_BASE_URL`, and `ANTHROPIC_API_KEY`. CI runs static verification only (no live model calls or API keys stored in the repo).

## Local Verification

```bash
./scripts/verify.sh
```

Python subproject verification (same as CI):

```bash
cd projects/verifier-guided-agentic-training
python -m pip install -e .
python -m unittest discover -s tests -v
python examples/demo.py
```

## License

Exercise code follows the upstream [MIT License](https://github.com/Leihb/learn-agent-the-hard-way/blob/main/LICENSE); original book prose belongs to Leihb (CC BY-NC-SA 4.0).
