---
type: ssot
owner: governance-team
last_updated: 2026-09-03
last-reviewed: 2026-12-23

lifecycle: entry
status: active
---

# AGENTS.md — Family Hub

> Scope: project-local developer guide for `family-hub`.
> Workspace rules live in [`https://github.com/starlink-awaken/omostation/blob/main/AGENTS.md`](https://github.com/starlink-awaken/omostation/blob/main/AGENTS.md); project metadata lives in [`https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml`](https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml).

## Role

- Layer: X
- Stack: Python / FastMCP
- Responsibility: 家庭数字枢纽与本地家庭任务/数据服务

Do not copy volatile facts such as test counts, tool counts, service counts, ports, or current health into this file.

## Before Editing

1. Read this file and [`CLAUDE.md`](CLAUDE.md) when it exists.
2. Check `git status --short` inside this project and at the workspace root.
3. Read the specific source or tests you are about to change.
4. Prefer project-local commands and targeted tests.

## Commands

    ```bash
    uv sync
uv run pytest "tests/" -q
    ```

## Key Files

- `src/`
- `server.py`
- `data/`

## Gotchas

- Dependabot 语言依赖分组仅含 minor/patch（`update-types`），跨大版本单独开 PR；`groups` 配 `patterns: ["*"]` 会绕过 `ignore` 的 semver-major 限制。

- `本地 SQLite/家庭数据不要提交。`
- LLM Gateway 地址以环境变量和端口注册表为准。
- `bun.lock` 与 `uv.lock` 均跟踪入库，变更依赖后须同步提交；`.pytest_cache/`、`.ruff_cache/`、`*.egg-info/` 等本地缓存/构建元数据不入库。

## Verification

- Documentation-only changes: run `uv run --with "pyyaml" python "https://github.com/starlink-awaken/omostation/blob/main/bin/ssot/doc-ssot-lint.py" --json` from this project or from the workspace root.
- Code changes: run the narrowest relevant project test first, then broaden if shared contracts changed.
- Cross-layer behavior: verify the caller and the callee, not just the touched module.

## SSOT Pointers

- Workspace architecture: [`https://github.com/starlink-awaken/omostation/blob/main/ARCHITECTURE.md`](https://github.com/starlink-awaken/omostation/blob/main/ARCHITECTURE.md)
- Layer index: [`https://github.com/starlink-awaken/omostation/blob/main/LAYER-INDEX.md`](https://github.com/starlink-awaken/omostation/blob/main/LAYER-INDEX.md)
- Project metadata: [`https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml`](https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml)
- Runtime state: [`https://github.com/starlink-awaken/omostation/blob/main/.omo/state/system.yaml`](https://github.com/starlink-awaken/omostation/blob/main/.omo/state/system.yaml)（运行态文件，未入库；按需用 `bin/gac/materialize-system-state.py` 物化）
