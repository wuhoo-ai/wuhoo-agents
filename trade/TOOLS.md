# TOOLS.md — trade-agent 工具笔记

## 模型配置

**主模型**: `bailian/qwen3.5-plus`
**API**: `https://coding.dashscope.aliyuncs.com/v1`

## Skills 依赖

### 核心 Skills (~/.openclaw/skills/)
| Skill | 用途 |
|-------|------|
| futu-api | 富途 OpenAPI (57 脚本) |
| wuhoo-stock-deep-analysis | Workflow B 单股深度分析 |
| wuhoo-stock-autopick-trade | Workflow C 多市场自动选股 |
| wuhoo-trade-diagnose | Workflow D 持仓诊断 |
| stock-pick | A 股因子选股 |
| wuhoo-news-rss | RSS 资讯引擎 |

## 数据源

| 数据源 | 用途 | 环境变量 |
|--------|------|----------|
| Tushare Pro | A 股财务/行情 | `TUSHARE_TOKEN` |
| AkShare | A 股实时行情 | `pip install akshare` |
| 富途 OpenAPI | 港股/美股行情+交易 | `FUTU_HOST`, `FUTU_PORT` |
| Jina Search | 金融新闻/公告 | `JINA_API_KEY` |

## 富途 OpenD 配置

```
主机: 127.0.0.1
端口: 11111
环境: SIMULATE (模拟) / REAL (实盘)
```

### 市场-账户映射
| 市场 | 交易上下文 | 账户 ID | 订单类型 |
|------|-----------|---------|----------|
| A 股 | OpenCNTradeContext | 18767295 | DAY |
| 港股 | OpenHKTradeContext | 18767294 | DAY |
| 美股 | OpenUSTradeContext | 18767299 | GTC |

## 风控配置

- 单股 ≤ 20%，单行业 ≤ 40%
- 现金 ≥ 10%
- 止损: -8%/笔, -15%/账户
- 连续 3 笔亏损暂停复盘

## Python 环境

```bash
source ~/.openclaw/workspace/agents/trade/venv-futu/bin/activate
# 已安装: futu-api, yfinance, pandas, akshare
```
