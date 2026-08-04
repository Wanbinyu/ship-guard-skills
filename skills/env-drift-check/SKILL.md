---
name: env-drift-check
description: >
  Detect drift between env examples, docs, and real config needs. Use when onboarding
  fails, deploy misses vars, or Chinese "环境变量", ".env", "配置对不上", "env drift".
---

# Env Drift Check

## Overview

Compare `.env.example`, README setup, code `process.env` / config reads, and CI secrets list for missing or undocumented keys.

## Steps

1. Collect sources: example env, docs, code references, deploy manifests.  
2. Build union of required keys.  
3. Mark: documented | in-example | in-code | in-CI | missing.  
4. Flag secrets that appear in examples as real values.  
5. Produce fix list: add to example (empty), docs, or remove dead reads.  

## Exit criteria

- [ ] Matrix of keys  
- [ ] Gaps listed  
- [ ] Secret leakage in examples checked  
- [ ] Remediation list  

## Anti-patterns

- Committing real `.env`  
- Docs that say “set up env” with no key list  

## Output template

```markdown
## Env drift
| key | code | example | docs | CI | gap |
|-----|------|---------|------|-----|-----|
### Fixes
- [ ] ...
```
