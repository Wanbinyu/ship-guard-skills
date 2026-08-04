# Ship Guard Skills — 本地规划

**路径：** `G:\skill\ship-guard-skills`  
**定位：** Agent **写完代码之后、合并上线之前** 的实用护栏  
**明确不做：** 主模型/小模型分流、请求拦截路由（已归档到 `_archived/agent-runtime-skills`，别人做烂了）

## 痛点

Agent 能出 diff，但合并前缺的是：

- 密钥有没有漏进上下文/提交  
- 这次改动能不能安全合  
- flaky 还是真挂  
- 线上 bug 有没有最小复现  
- 特性开关会不会永久残留  
- 环境变量和文档是否漂移  

## MVP 9 skills

1. `using-ship-guard-skills` — 路由  
2. `secret-redact-before-ai` — 送进 AI 前脱敏  
3. `agent-diff-ship-check` — Agent diff 合并前检查  
4. `flake-vs-bug-triage` — flaky vs 真失败  
5. `minimal-repro-pack` — 最小复现包  
6. `customer-bug-to-failing-test` — 用户 bug → 先失败测试  
7. `feature-flag-lifecycle` — 特性开关全生命周期  
8. `env-drift-check` — .env / 配置漂移  
9. `dead-code-safe-delete` — 安全删死代码  

## 与前两包

| 包 | 层 |
|----|-----|
| api-platform | 接口契约 |
| ai-surface | Tool/MCP 契约 |
| **ship-guard** | **交付安全网** |
