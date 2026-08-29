#!/usr/bin/env bash
set -euo pipefail

mkdir -p /logs/verifier
workdir="${WORKDIR:-/workspace}"

WORKDIR="$workdir" python - <<'PY'
import json
import os
import sys

sys.path.insert(0, os.environ["WORKDIR"])
from port_parser import parse_port

valid_cases = [(1, 1), (" 8080 ", 8080), ("65535", 65535)]
invalid_cases = [True, "", "80.5", "http", 0, 65536, -1]
failures = []

for source, expected in valid_cases:
    try:
        actual = parse_port(source)
        if actual != expected:
            failures.append({"case": repr(source), "expected": expected, "actual": actual})
    except Exception as error:
        failures.append({"case": repr(source), "expected": expected, "error": type(error).__name__})

for source in invalid_cases:
    try:
        parse_port(source)
        failures.append({"case": repr(source), "expected_error": "ValueError"})
    except ValueError:
        pass
    except Exception as error:
        failures.append({"case": repr(source), "expected_error": "ValueError", "error": type(error).__name__})

report = {"tests_total": len(valid_cases) + len(invalid_cases), "tests_passed": len(valid_cases) + len(invalid_cases) - len(failures), "failures": failures}
report["reward"] = 1 if not failures else 0
with open("/logs/verifier/report.json", "w", encoding="utf-8") as output:
    json.dump(report, output, ensure_ascii=True, indent=2)
    output.write("\n")
with open("/logs/verifier/reward.json", "w", encoding="utf-8") as output:
    json.dump({key: report[key] for key in ("reward", "tests_passed", "tests_total")}, output)
    output.write("\n")
if failures:
    print(json.dumps(report, ensure_ascii=True))
    raise SystemExit(1)
PY
