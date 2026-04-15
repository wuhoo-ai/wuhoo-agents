# TOOLS.md — main-agent 工具笔记

## 模型配置

**主模型**: `bailian/qwen3.5-plus`
**API**: `https://coding.dashscope.aliyuncs.com/v1`

## 信息检索

### Jina Search
```bash
# 基础搜索
exec curl -s -X POST "https://api.jina.ai/v1/search" \
  -H "Authorization: Bearer $JINA_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"q": "关键词", "count": 8}'

# 读取 URL 全文
exec curl -s -H "Authorization: Bearer $JINA_API_KEY" "https://r.jina.ai/https://example.com"
```

### 时间过滤参数
| 参数 | 说明 |
|------|------|
| `pd` | 最近 1 天 |
| `pw` | 最近 1 周 |
| `pm` | 最近 1 月 |
| `py` | 最近 1 年 |

## Skills

### 全局 Skills (~/.openclaw/skills/)
- `jina_search` — 信息检索
- `web_fetch` — 网页内容提取
- `wuhoo-news-rss` — RSS 资讯引擎
- `wuhoo-stock-pick` — 多市场因子选股
- `futu-api` — 富途 OpenAPI

## 环境变量

所有敏感配置在 `~/.openclaw/.env`:
- `BAILIAN_API_KEY` — 百炼 API
- `JINA_API_KEY` — Jina AI
- `TUSHARE_TOKEN` — Tushare Pro
- `GATEWAY_AUTH_TOKEN` — 网关认证

## 常用命令

```bash
# 查看 OpenClaw 状态
openclaw status

# 查看当前模型配置
openclaw config get agents.defaults.model
```
