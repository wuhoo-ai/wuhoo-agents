# TOOLS.md — debate-agent 工具笔记

## 模型配置

**主模型**: `bailian/qwen3.5-plus`
**API**: `https://coding.dashscope.aliyuncs.com/v1`

## Python 依赖

```bash
cd ~/.openclaw/workspace/agents/debate
pip install requests pyyaml
```

## 数据适配器

| 适配器 | 模块 | 数据源 |
|--------|------|--------|
| QuantaAlpha | `quantaalpha_adapter.py` | 因子数据 |
| AkShare | `akshare_adapter.py` | 技术面/行情 |
| TrendRadar | `trendradar_adapter.py` | 舆情数据 |
| News RSS | `news_rss_adapter.py` | RSS 资讯 |
| Web Search | `web_search_adapter.py` | 网络搜索 |
| Fundamental | `fundamental_adapter.py` | 基本面数据 |

## 数据聚合

```python
from adapters.data_aggregator import DataAggregator
aggregator = DataAggregator()
data = aggregator.get_all_data("600519.SH", "贵州茅台")
```

## 内部模块

| 模块 | 文件 | 用途 |
|------|------|------|
| 辩论协议 | `protocols/debate_protocol.py` | 辩论流程控制 |
| 风控规则 | `rules/risk_rules.yaml` | 风控参数 |
| 数据模型 | `schemas/debate_record.json` | 辩论记录格式 |

## 环境变量

- `BAILIAN_API_KEY` — 百炼 API
- `TUSHARE_TOKEN` — Tushare Pro（可选）
- `JINA_API_KEY` — Jina AI 搜索（可选）
