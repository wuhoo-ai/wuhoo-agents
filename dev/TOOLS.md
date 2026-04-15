# TOOLS.md — dev-agent 工具笔记

## 模型配置

**主模型**: `bailian/qwen3-coder-next`
**API**: `https://coding.dashscope.aliyuncs.com/v1`

## Python 环境

| Agent | 虚拟环境 |
|-------|----------|
| debate | `~/.openclaw/workspace/agents/debate/venv/` |
| trade | `~/.openclaw/workspace/agents/trade/venv-futu/` |

## 项目路径

| 项目 | 路径 |
|------|------|
| Agent 代码 | `~/wuhoo-agents/` (软链接 `~/.openclaw/workspace/agents/`) |
| Skills | `~/wuhoo-skills/` (软链接 `~/.openclaw/skills/`) |
| 配置 | `~/.openclaw/` |

## Git 规范

```
<type>(<scope>): <subject>
```

**Type**: feat | fix | docs | style | refactor | test | chore

## 代码审查清单

- [ ] 代码逻辑正确
- [ ] 边界条件处理
- [ ] 错误处理完善
- [ ] 性能无明显问题
- [ ] 无安全漏洞
- [ ] 代码可读性好
- [ ] 测试覆盖关键逻辑
