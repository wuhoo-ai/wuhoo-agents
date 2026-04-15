# DEPLOY.md — wuhoo-agents 部署指南

## 快速开始

```bash
cd ~/wuhoo-agents
bash scripts/setup.sh
```

## 环境要求

- Python 3.11+
- git
- 网络访问（API 调用）

## Agent 目录结构

```
wuhoo-agents/
├── main/        # main-agent — 日常助手
│   ├── SOUL.md, AGENTS.md, TOOLS.md, USER.md
│   └── memory/
├── trade/       # trade-agent — 量化交易
│   ├── SOUL.md, AGENTS.md, TOOLS.md, USER.md
│   ├── workflow_c_multi_market.py    # 交易流程编排
│   ├── workflow_c_hk_trade.py
│   ├── workflow_c_cn_analysis.py
│   ├── risk_manager.py
│   ├── portfolio_metrics.py
│   ├── audit_module.py
│   └── venv-futu/
├── debate/      # debate-agent — 多空辩论 + 独立诊断
│   ├── SOUL.md, AGENTS.md, TOOLS.md, USER.md
│   ├── run_debate.py
│   ├── workflow_diagnose.py          # 独立持仓诊断
│   ├── agents/
│   ├── adapters/
│   ├── protocols/
│   ├── rules/
│   ├── schemas/
│   └── venv/
└── dev/         # dev-agent — 代码开发
    ├── SOUL.md, AGENTS.md, TOOLS.md, USER.md
    └── utils/
```

## Skills 依赖矩阵

| Agent | Skill | 必须 | 用途 |
|-------|-------|------|------|
| main | jina_search | ✅ | 信息检索 |
| main | wuhoo-news-rss | ✅ | RSS 资讯引擎 |
| main | wuhoo-stock-pick | ✅ | 多市场因子选股 |
| trade | futu-api | ✅ | 富途 OpenAPI |
| trade | wuhoo-stock-deep-analysis | ✅ | Workflow B（被 workflow_c 调用） |
| trade | wuhoo-stock-trade | ✅ | Workflow C |
| trade | wuhoo-news-rss | ✅ | 资讯 |
| debate | wuhoo-news-rss | ✅ | RSS 资讯 |
| debate | wuhoo-trade-diagnose | ✅ | Workflow D（独立触发） |
| dev | (无外部 skill 依赖) | - | 使用内置工具 |

## Skill 代码分布

能力代码在 skill 层，流程编排代码在 agent 层：

```
wuhoo-skills/                          wuhoo-agents/
├── wuhoo-stock-pick/                  ├── trade/
│   └── stock_pick.py                  │   ├── workflow_c_multi_market.py
├── wuhoo-stock-deep-analysis/         │   ├── workflow_c_hk_trade.py
│   ├── deep_analysis.py               │   ├── workflow_c_cn_analysis.py
│   ├── strategy_report.py             │   ├── risk_manager.py
│   └── b_audit.py                     │   └── audit_module.py
├── wuhoo-trade-diagnose/              ├── debate/
│   └── diagnose.py                    │   ├── run_debate.py
├── wuhoo-stock-trade/                 │   └── workflow_diagnose.py
│   └── SKILL.md (描述层)              └── dev/
└── wuhoo-news-rss/
    └── src/fetcher.py
```

## Skills 加载

Skills 通过 `~/.openclaw/skills/` 软链接指向 `~/wuhoo-skills/`。
openclaw.json 通过 `skills.load.extraDirs: ["~/.openclaw/skills"]` 加载。

## 初始化流程

1. 克隆仓库
2. 运行 `scripts/setup.sh` 创建虚拟环境 + 安装依赖
3. 配置 `~/.openclaw/.env` 环境变量
4. 验证软链接指向正确

## 环境变量

必需变量在 `~/.openclaw/.env`:

```bash
BAILIAN_API_KEY=        # 百炼 API
JINA_API_KEY=           # Jina AI 搜索
TUSHARE_TOKEN=          # Tushare Pro
GATEWAY_AUTH_TOKEN=     # 网关认证
FUTU_HOST=127.0.0.1     # 富途 OpenD 主机
FUTU_PORT=11111         # 富途 OpenD 端口
```
