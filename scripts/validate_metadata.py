#!/usr/bin/env python3
import json
import os

SCHEMA_KEYS = {"id", "title", "description", "severity", "provider", "category", "enabled"}


def validate_metadata(path):
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)

    missing = SCHEMA_KEYS - data.keys()
    if missing:
        raise ValueError(f"Metadata file {path} is missing required keys: {sorted(missing)}")

    if not isinstance(data["enabled"], bool):
        raise ValueError(f"Metadata file {path} has invalid 'enabled' value; expected boolean.")


if __name__ == "__main__":
    root = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
    failed = False

    for dirpath, _, filenames in os.walk(root):
        for filename in filenames:
            if filename.endswith(".json"):
                try:
                    validate_metadata(os.path.join(dirpath, filename))
                except Exception as exc:
                    print(f"ERROR: {exc}")
                    failed = True

    if failed:
        raise SystemExit(1)
    print("All metadata files are valid.")
