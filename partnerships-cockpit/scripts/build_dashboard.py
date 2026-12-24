#!/usr/bin/env python3
"""Fill the dashboard template with your data.

Usage: build_dashboard.py <data.json> <output.html>

Reads templates/dashboard.html, replaces the JSON inside the
<script id="cockpit-data"> tag with the contents of data.json, writes output.
Standard library only.
"""
import json
import re
import sys
from pathlib import Path

REQUIRED = ["owner", "asOf", "periodStart", "periodEnd", "annualTarget", "stages", "won", "open"]


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__)
        return 1
    data_path, out_path = Path(sys.argv[1]), Path(sys.argv[2])
    data = json.loads(data_path.read_text())
    missing = [k for k in REQUIRED if k not in data]
    if missing:
        print("data.json is missing: " + ", ".join(missing), file=sys.stderr)
        return 1
    stage_names = {s["name"] for s in data["stages"]}
    for d in data["open"]:
        if d.get("stage") not in stage_names:
            print(f"Open deal has unknown stage {d.get('stage')!r}: {d.get('name')}", file=sys.stderr)
            return 1
    template = (Path(__file__).resolve().parent.parent / "templates" / "dashboard.html").read_text()
    payload = json.dumps(data, indent=2).replace("</", "<\\/")
    pattern = re.compile(r'(<script type="application/json" id="cockpit-data">)(.*?)(</script>)', re.S)
    if not pattern.search(template):
        print("Template is missing the cockpit-data tag.", file=sys.stderr)
        return 1
    out = pattern.sub(lambda m: m.group(1) + "\n" + payload + "\n" + m.group(3), template, count=1)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(out)
    print(f"Wrote {out_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
