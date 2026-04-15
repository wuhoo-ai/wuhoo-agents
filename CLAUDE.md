# Agent Code Repository CLAUDE.md

Wuhoo Agent 业务代码仓库。与 Agent 网关选型无关，可独立迭代。
包含 main/trade/debate/dev 四个 agent 的业务代码。

## 仓库结构

```
~/wuhoo-agents/
├── main/     # 主 Agent — 日常助手、信息检索、任务路由
├── trade/    # 交易 Agent — 量化交易、市场分析、风险管理
├── debate/   # 辩论 Agent — 多 agent 辩论分析股票
└── dev/      # 开发 Agent — 代码生成、审查、调试
```

## Agent 架构

### Debate Agent (`debate/`)
多 agent 辩论系统，包含 bull/bear/risk/portfolio manager 等角色。
- `adapters/` — 数据源适配器（akshare, quantaalpha, trendradar, news-rss 等）
- `agents/` — 各辩论角色（base_agent, bull_agent, bear_agent, risk_agent, portfolio_manager）
- `protocols/` — 辩论协议定义
- `schemas/` — 数据模型

### Trade Agent (`trade/`)
- Workflow A: 因子挖掘 (`workflow_a_*.py`)
- Workflow B: 深度分析 (`workflow_b_*.py`)
- Workflow C: 多市场交易 (`workflow_c_*.py`)
- Workflow D: 持仓诊断 (`workflow_d_*.py`)
- `trade/` — 交易核心逻辑

## Python 环境

各 agent 的 venv 目录已被 gitignore 排除：
- debate: `~/.openclaw/workspace/agents/debate/venv/`
- trade: `~/.openclaw/workspace/agents/trade/venv-futu/`

## 软链接

```
~/.openclaw/workspace/agents/ → ~/wuhoo-agents/
```

## Skills 依赖

Skills 通过 `~/wuhoo-skills/` 提供。
