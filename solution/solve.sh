#!/usr/bin/env bash
set -euo pipefail

cat > /workspace/port_parser.py <<'PY'
def parse_port(value: int | str) -> int:
    """Parse and validate a TCP port number."""
    if isinstance(value, bool):
        raise ValueError("port must be an integer")
    if isinstance(value, str):
        text = value.strip()
        if not text or not text.isdecimal():
            raise ValueError("port must be a decimal integer")
        value = int(text)
    if not isinstance(value, int) or not 1 <= value <= 65535:
        raise ValueError("port is outside the valid range")
    return value
PY
