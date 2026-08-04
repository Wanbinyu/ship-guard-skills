#!/usr/bin/env python3
from pathlib import Path
import re, sys
ROOT = Path(__file__).resolve().parents[1] / "skills"
REQ = ["## Overview", "## Steps", "## Exit criteria", "## Anti-patterns", "## Output template"]
fail = 0
for d in sorted(p for p in ROOT.iterdir() if p.is_dir()):
    p = d / "SKILL.md"
    if not p.exists():
        print("FAIL", d.name); fail += 1; continue
    t = p.read_text(encoding="utf-8")
    if not t.startswith("---"):
        print("FAIL", d.name, "fm"); fail += 1; continue
    end = t.find("\n---", 3)
    body = t[end + 4 :]
    name_m = re.search(r"^name:\s*(.+)$", t[:end], re.M)
    name = name_m.group(1).strip() if name_m else ""
    errs = []
    if name != d.name: errs.append("name mismatch")
    for s in REQ:
        if s not in body: errs.append(s)
    if "- [ ]" not in body: errs.append("checkboxes")
    if errs:
        print("FAIL", d.name, errs); fail += 1
    else:
        print("OK  ", d.name)
sys.exit(1 if fail else 0)
