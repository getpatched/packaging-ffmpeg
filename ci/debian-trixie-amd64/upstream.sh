#!/usr/bin/env bash
set -euo pipefail

# The Debian standard build runs FATE. Each completed case writes its
# own report in tests/data/fate. TEST lines alone only indicate starts.
python3 - <<'PY'
from pathlib import Path
import xml.etree.ElementTree as ET

reports = sorted(Path("debian/standard/tests/data/fate").glob("*.rep"))
if len(reports) < 1631:
    raise SystemExit(f"Only {len(reports)} completed FATE cases")
suite = ET.Element("testsuite", name="FATE", tests=str(len(reports)))
for report in reports:
    if report.read_text().strip() != f"{report.stem}:0::":
        raise SystemExit(f"Failed, ignored or invalid FATE result in {report.name}")
    ET.SubElement(suite, "testcase", name=report.stem)
ET.ElementTree(suite).write("/reports/upstream-junit.xml", encoding="utf-8")
PY
