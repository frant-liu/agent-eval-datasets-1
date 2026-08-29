# Fix the port parser

Fix `port_parser.py` in the current working directory.

`parse_port(value)` must accept an integer or a decimal string with optional surrounding whitespace, and return an integer in the inclusive range `1` through `65535`.

It must raise `ValueError` for booleans, empty strings, non-decimal strings, fractional values, and values outside the valid range. Keep the public function name unchanged.
