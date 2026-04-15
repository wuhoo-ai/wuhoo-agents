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

### Main Agent (`main/`)
日常助手 + 信息检索 + 任务路由。不做代码执行和交易。

### Trade Agent (`trade/`)
- Workflow B: 单股深度分析 (`workflow_b_deep_analysis.py`)
- Workflow C: 多市场交易 (`workflow_c_multi_market.py`)
- Workflow D: 持仓诊断 (`workflow_d_trade_diagnose.py`)
- `risk_manager.py` — 风控检查
- `portfolio_metrics.py` — 组合指标
- `audit_module.py` — Workflow C 审计
- `approval_manager.py` — 人工审批

### Debate Agent (`debate/`)
多 agent 辩论系统，bull/bear/risk/portfolio manager 等角色。
- `agents/` — 辩论角色
- `adapters/` — 数据源适配器
- `protocols/` — 辩论协议
- `rules/` — 风控规则
- `schemas/` — 数据模型
- `run_debate.py` — 主入口

### Dev Agent (`dev/`)
代码生成、审查、调试。

## Python 环境

各 agent 的 venv 目录：
- debate: `debate/venv/`
- trade: `trade/venv-futu/`

## 测试

```bash
python -m pytest trade/tests/ debate/tests/ -v
```

详见 `TEST.md`

## 部署

```bash
bash scripts/setup.sh
```

详见 `DEPLOY.md`

## Skills 依赖

Skills 通过 `~/wuhoo-skills/` 提供（独立仓库）。

## 软链接

```
~/.openclaw/workspace/agents/ → ~/wuhoo-agents/
```
