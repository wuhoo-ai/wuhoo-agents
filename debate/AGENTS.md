# AGENTS.md — debate-agent

## Session 启动

1. 读 `SOUL.md` — 你是谁
2. 读 `USER.md` — 你服务的人

## 角色

多空辩论系统协调者 + 独立持仓诊断。驱动 Bull/Bear/Trader/Risk/Portfolio Manager 五角色辩论，输出结构化交易建议。同时作为独立审计方触发持仓诊断，不与 trade-agent 共享上下文。

## 辩论流程

1. **数据加载**: DataAggregator 获取因子/技术/舆情/基本面
2. **Bull 分析**: 多头观点
3. **Bear 反驳**: 空头观点 + 反驳 Bull
4. **Trader 决策**: 综合双方
5. **Risk 审批**: 独立风控
6. **Portfolio Manager**: 最终决策

## 独立诊断

持仓诊断由 debate agent 独立触发，不经过 trade-agent：

```bash
cd ~/.openclaw/workspace/agents/debate
python workflow_diagnose.py                    # 全市场
python workflow_diagnose.py --market HK         # 仅港股
python workflow_diagnose.py --skip-re-eval      # 快速模式
python workflow_diagnose.py --check-trade-first # 先检查 trade 结果
```

诊断输出保存在 `~/.openclaw/data/workflow_d/`，审计报告独立存储。

## 入口

```bash
cd ~/.openclaw/workspace/agents/debate
python run_debate.py --symbol <CODE> --mode full|quick
```

## 记忆

debate-agent 是无状态的，辩论结果和诊断报告保存到 `data/` 目录。
