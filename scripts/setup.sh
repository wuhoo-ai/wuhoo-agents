#!/usr/bin/env bash
# ============================================================
# wuhoo-agents 环境初始化脚本
# 用法: bash scripts/setup.sh
# ============================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

echo "=========================================="
echo "  wuhoo-agents 环境初始化"
echo "=========================================="

# ============================================================
# 1. 检查 Python
# ============================================================
echo -n "[1/6] 检查 Python... "
if command -v python3 &>/dev/null; then
    PY_VERSION=$(python3 --version | awk '{print $2}')
    echo "✅ Python $PY_VERSION"
else
    echo "❌ 未找到 python3"
    exit 1
fi

# ============================================================
# 2. 检查 .env
# ============================================================
ENV_FILE="$HOME/.openclaw/.env"
echo -n "[2/6] 检查 .env... "
if [ -f "$ENV_FILE" ]; then
    echo "✅ $ENV_FILE"
    # 验证关键变量
    MISSING=()
    for key in BAILIAN_API_KEY JINA_API_KEY; do
        if ! grep -q "^${key}=" "$ENV_FILE" 2>/dev/null; then
            MISSING+=("$key")
        fi
    done
    if [ ${#MISSING[@]} -gt 0 ]; then
        echo "  ⚠️  缺少环境变量: ${MISSING[*]}"
    fi
else
    echo "⚠️  $ENV_FILE 不存在，请创建"
    cat <<EOF
  示例:
    BAILIAN_API_KEY=your-key
    JINA_API_KEY=your-key
    TUSHARE_TOKEN=your-token
EOF
fi

# ============================================================
# 3. 检查软链接
# ============================================================
echo -n "[3/6] 检查软链接... "
BROKEN=0
for link in "$HOME/.openclaw/workspace/agents" "$HOME/.openclaw/skills"; do
    if [ -L "$link" ] && [ -e "$link" ]; then
        echo "✅ $link → $(readlink "$link")"
    elif [ -e "$link" ]; then
        echo "⚠️  $link 存在但不是软链接"
        BROKEN=1
    else
        echo "⚠️  $link 不存在"
        BROKEN=1
    fi
done

# ============================================================
# 4. 创建 debate venv
# ============================================================
DEBATE_VENV="$ROOT_DIR/debate/venv"
echo -n "[4/6] 创建 debate venv... "
if [ -f "$DEBATE_VENV/bin/activate" ]; then
    echo "✅ 已存在"
else
    python3 -m venv "$DEBATE_VENV"
    source "$DEBATE_VENV/bin/activate"
    pip install -q requests pyyaml akshare
    echo "✅ 已创建 + 安装依赖"
fi

# ============================================================
# 5. 创建 trade venv-futu
# ============================================================
TRADE_VENV="$ROOT_DIR/trade/venv-futu"
echo -n "[5/6] 创建 trade venv-futu... "
if [ -f "$TRADE_VENV/bin/activate" ]; then
    echo "✅ 已存在"
else
    python3 -m venv "$TRADE_VENV"
    source "$TRADE_VENV/bin/activate"
    pip install -q futu-api yfinance pandas akshare
    echo "✅ 已创建 + 安装依赖"
fi

# ============================================================
# 6. 验证 Skills
# ============================================================
echo "[6/6] 验证 Skills..."
SKILLS_DIR="$HOME/.openclaw/skills"
REQUIRED_SKILLS=(
    "wuhoo-stock-deep-analysis"
    "wuhoo-stock-autopick-trade"
    "wuhoo-trade-diagnose"
    "wuhoo-news-rss"
    "futu-api"
    "stock-pick"
)
for skill in "${REQUIRED_SKILLS[@]}"; do
    if [ -d "$SKILLS_DIR/$skill" ]; then
        echo "  ✅ $skill"
    else
        echo "  ❌ $skill — 未安装"
    fi
done

# ============================================================
# 完成
# ============================================================
echo ""
echo "=========================================="
echo "  ✅ 初始化完成"
echo "=========================================="
echo ""
echo "验证辩论系统:"
echo "  cd $ROOT_DIR/debate && python run_debate.py --symbol 600519.SH --mode quick"
echo ""
echo "验证交易系统:"
echo "  source $TRADE_VENV/bin/activate"
echo "  python $ROOT_DIR/trade/workflow_b_deep_analysis.py --code 600519"
