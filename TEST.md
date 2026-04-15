# TEST.md — 测试规范

## 测试结构

```
wuhoo-agents/
├── trade/tests/
│   ├── test_audit.py      # Workflow B 审计模块测试
│   └── test_risk.py       # 风控 + 组合指标测试
├── debate/tests/
│   └── test_debate.py     # 辩论 Agent + 适配器测试
└── scripts/
    └── setup.sh           # 环境初始化（含验证）
```

## 运行测试

```bash
# 全部测试
cd ~/wuhoo-agents
python -m pytest trade/tests/ debate/tests/ -v

# Trade 专项
python -m pytest trade/tests/ -v

# Debate 专项
python -m pytest debate/tests/ -v

# 单个测试
python -m pytest trade/tests/test_audit.py::TestWorkflowBAudit::test_audit_complete_data -v
```

## 测试策略

### 1. 审计模块 (`trade/audit_module.py`, `wuhoo-stock-deep-analysis/b_audit.py`)

两个审计模块服务于不同 Workflow，保持独立：
- `audit_module.py` — Workflow C 审计（数据溯源、fallback 检测、一致性）
- `b_audit.py` — Workflow B 审计（数据获取、估值、辩论质量）

### 2. 风控模块 (`trade/risk_manager.py`)

测试仓位限制、止损规则等核心风控逻辑。

### 3. 辩论系统 (`debate/`)

测试 Agent 初始化、协议流程、适配器导入、数据聚合器。

## CI 建议

未来可接入 CI 时：
```yaml
test:
  run: python -m pytest trade/tests/ debate/tests/ -v --tb=short
```
