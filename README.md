# Ship Guard Skills

**English** | [中文](README.zh-CN.md)

<p align="center">
  <strong>Agent wrote the diff. Can you ship it?</strong><br/>
  Practical guards between AI output and production.
</p>

**Not** multi-model request routing (archived; crowded space).  
This pack is the **delivery safety net**.

---

## Start here (60s)

```powershell
git clone https://github.com/Wanbinyu/ship-guard-skills.git
cd ship-guard-skills
.\scripts\install.ps1 -Claude
```

The default install updates this package's files without deleting unrelated files. Use
`-Clean` only when you explicitly want to remove each existing package skill directory
before copying. Use `-Project` to install into the current project's `.claude/skills`,
`.agents/skills`, and `.cursor/skills` directories.

Restart Claude, try:

```text
Run agent-diff-ship-check on my current uncommitted changes.
Also scan for secrets before I paste more logs into chat.
```

---

## Why

| Gap | Skill |
|-----|--------|
| Secrets in prompts/commits | `secret-redact-before-ai` |
| AI PR looks fine, merges broken | `agent-diff-ship-check` |
| CI red: flake or real? | `flake-vs-bug-triage` |
| Prod bug, no repro | `minimal-repro-pack` |
| Ticket → code without test | `customer-bug-to-failing-test` |
| Flags never die | `feature-flag-lifecycle` |
| Works on my machine / missing env | `env-drift-check` |
| Agent left dead exports | `dead-code-safe-delete` |

---

## Skills (9)

| Skill | Job |
|-------|-----|
| [`using-ship-guard-skills`](skills/using-ship-guard-skills/SKILL.md) | Router |
| [`secret-redact-before-ai`](skills/secret-redact-before-ai/SKILL.md) | Redact before AI sees data |
| [`agent-diff-ship-check`](skills/agent-diff-ship-check/SKILL.md) | Pre-merge check for agent diffs |
| [`flake-vs-bug-triage`](skills/flake-vs-bug-triage/SKILL.md) | Flake vs real failure |
| [`minimal-repro-pack`](skills/minimal-repro-pack/SKILL.md) | Minimal repro bundle |
| [`customer-bug-to-failing-test`](skills/customer-bug-to-failing-test/SKILL.md) | Bug → red test first |
| [`feature-flag-lifecycle`](skills/feature-flag-lifecycle/SKILL.md) | Flag add → cleanup |
| [`env-drift-check`](skills/env-drift-check/SKILL.md) | Env/docs drift |
| [`dead-code-safe-delete`](skills/dead-code-safe-delete/SKILL.md) | Safe dead code removal |

---

## Sister packs

| Pack | Layer |
|------|--------|
| api-platform-skills | HTTP contracts |
| ai-surface-skills | Tool/MCP contracts |
| **ship-guard-skills** | **Ship / delivery guards** |

## License

MIT. This repository is the canonical source for the 9 skills listed above.

## Validate locally

```powershell
python scripts/validate_skills.py
python scripts/smoke_install.py
```
