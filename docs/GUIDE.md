# Family Hub 引导与使用手册

> 家庭数字枢纽（FastMCP）。

## 这是什么

Family Hub 把家庭场景的设备/服务/知识聚合到一个枢纽，通过 FastMCP 暴露能力，
供人与 Agent 使用。

## 安装

```bash
uv sync
```

## 快速开始

```bash
uv run pytest tests/ -q
```

## 命令参考

该仓以**服务**形式提供能力（无独立 CLI）。上层入口见 `cockpit`。

## 示例

- [`../examples/family_hub_demo.sh`](../examples/family_hub_demo.sh)

## 延伸阅读

- [README.md](../README.md) · [docs/ARCHITECTURE.md](ARCHITECTURE.md)
