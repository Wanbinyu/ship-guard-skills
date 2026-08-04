# AGENTS.md — Ship Guard Skills

1. This pack is about **shipping safely after AI writes code**, not multi-model routing.
2. Prefer failing closed: if secrets or ship-check fail, block merge advice.
3. Never invent green tests — `customer-bug-to-failing-test` means red first.
4. Feature flags need an owner and a removal plan, not eternal `if (flag)`.
5. Do not re-teach API/MCP contracts — use other packs for that.
