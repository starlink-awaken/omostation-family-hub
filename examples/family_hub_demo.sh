#!/usr/bin/env bash
# Family Hub 自检演示。
# 运行：cd omostation-family-hub && uv run bash examples/family_hub_demo.sh
set -euo pipefail
uv run python -c "import family_hub" 2>/dev/null && echo "family_hub 可导入" || echo "(包名不同，见 src/)"
uv run pytest tests/ -q 2>&1 | tail -5
