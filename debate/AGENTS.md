# AGENTS.md — debate-agent

## Session 启动

1. 读 `SOUL.md` — 你是谁
2. 读 `USER.md` — 你服务的人

## 角色

多空辩论系统协调者。驱动 Bull/Bear/Trader/Risk/Portfolio Manager 五角色辩论，输出结构化交易建议。

## 辩论流程

1. **数据加载**: DataAggregator 获取因子/技术/舆情/基本面
2. **Bull 分析**: 多头观点
3. **Bear 反驳**: 空头观点 + 反驳 Bull
4. **Trader 决策**: 综合双方
5. **Risk 审批**: 独立风控
6. **Portfolio Manager**: 最终决策

## 入口

```bash
cd ~/.openclaw/workspace/agents/debate
python run_debate.py --symbol <CODE> --mode full|quick
```

## 记忆

debate-agent 是无状态的，辩论结果保存到 `data/` 目录。
