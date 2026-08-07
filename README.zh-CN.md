# Ship Guard Skills

[English](README.md) | **中文**

<p align="center">
  <strong>Agent 写完了。能不能合？</strong><br/>
  AI 出码与上线之间的实用护栏
</p>

本地：`G:\skill\ship-guard-skills`

**不做** 主模型/小模型分流（已归档，赛道拥挤）。  
本包做 **交付安全网**。

---

## 先做这两步

```powershell
cd G:\skill\ship-guard-skills
.\scripts\install.ps1 -Claude
```

默认安装只更新本包已有文件，不会删除目标目录中的其他文件。只有显式使用
`-Clean` 才会在复制前清理每个已有的本包 skill 目录。使用 `-Project` 可安装到当前项目的
`.claude/skills`、`.agents/skills` 和 `.cursor/skills`。

```text
对当前未提交改动跑 agent-diff-ship-check。
我还要贴日志进 AI，先用 secret-redact-before-ai 扫一遍。
```

---

## 解决什么问题

| 痛点 | Skill |
|------|--------|
| 密钥/token 进对话或 commit | `secret-redact-before-ai` |
| Agent PR 看起来能合，实际埋雷 | `agent-diff-ship-check` |
| CI 红了：偶发还是真 bug | `flake-vs-bug-triage` |
| 线上有问题，本地难复现 | `minimal-repro-pack` |
| 工单直接改代码、没有失败用例 | `customer-bug-to-failing-test` |
| 特性开关加了从不删 | `feature-flag-lifecycle` |
| .env 和文档对不上 | `env-drift-check` |
| Agent 留下死代码 | `dead-code-safe-delete` |

## 9 个 skill

见 [README.md](README.md) 表格；每个含触发条件、步骤、完成标准、反模式、输出模板。

## 姊妹包

- HTTP 契约 → api-platform-skills  
- Tool/MCP → ai-surface-skills  
- **交付护栏 → 本包**

## 许可证

MIT · 当前本地优先。

## 本地校验

```powershell
python scripts/validate_skills.py
python scripts/smoke_install.py
```
