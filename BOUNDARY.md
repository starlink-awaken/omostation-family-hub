---
type: ssot
owner: governance-team
last_updated: 2026-09-03
last-reviewed: 2026-11-26
lifecycle: entry
status: active
---

# family-hub — System Boundary

> 本文档描述 family-hub 与 eCOS 系统其他部分的边界：暴露的接口、依赖的上游、影响的下游。
>
> 系统全景参见：[`https://github.com/starlink-awaken/omostation/blob/main/docs/PANORAMA.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/PANORAMA.md)

---

## 1. 暴露接口

### BOS URI



### 入口

- **Frontend dev**: `bun run dev` Vite
- **HTTP API**: `bun run api` :3001
- **MCP stdio**: `uv run python mcp_server.py` 
- **Dashboard source owner**: `apps/dashboard` (Phase A source ownership; no Cockpit/live cutover)

## 2. 上游依赖

- gbrain (L2)
- aetherforge-gateway (aetherforge/packages/gateway/)
- Household Documents through explicit read-only `FAMILY_DOCUMENTS_ROOT`

## 3. 下游影响



## 4. 配置 / SSOT

- 项目源码：`projects/family-hub/`
- 入口定义：`projects/family-hub/pyproject.toml` 或 `package.json`
- 测试：`cd projects/family-hub && bun run build && uv run python -m unittest discover -s tests -q`
- Dashboard generated data/cache/audit state: explicit `FAMILY_DASHBOARD_STATE_ROOT` outside Git and Documents
- Direct Documents writes: disabled pending OMO proposal/approval

## 架构演进与项目边界索引

参见工作区架构演进与项目边界：[`https://github.com/starlink-awaken/omostation/blob/main/docs/ARCHITECTURE-EVOLUTION.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/ARCHITECTURE-EVOLUTION.md)
