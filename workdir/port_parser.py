def parse_port(value: int | str) -> int:
    """Parse a TCP port number supplied by a user."""
    if isinstance(value, str):
        return int(value)
    return value
