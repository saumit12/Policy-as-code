#!/usr/bin/env python3
import json
import os
import re

SCHEMA_KEYS = {"id", "title", "description", "severity", "provider", "category", "enabled"}
ALLOWED_SEVERITIES = {"HIGH", "MEDIUM", "LOW"}
ALLOWED_PROVIDERS = {"aws"}
ALLOWED_CATEGORIES = {
    "encryption",
    "logging",
    "access-control",
    "network-security",
    "compliance",
    "disaster-recovery",
    "performance",
    "cost-optimization"
}
ID_PATTERN = re.compile(r"^[a-z0-9_]+_\d{2}$")


def validate_metadata(path):
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)

    missing = SCHEMA_KEYS - data.keys()
    if missing:
        raise ValueError(f"Metadata file {path} is missing required keys: {sorted(missing)}")

    # Validate id format (e.g., s3_01, cloudtrail_01)
    if not isinstance(data["id"], str):
        raise ValueError(f"Metadata file {path}: 'id' must be a string")
    if not ID_PATTERN.match(data["id"]):
        raise ValueError(f"Metadata file {path}: 'id' must match format '<service>_<number>' (e.g., s3_01)")

    # Validate title
    if not isinstance(data["title"], str):
        raise ValueError(f"Metadata file {path}: 'title' must be a string")
    if len(data["title"]) < 3 or len(data["title"]) > 100:
        raise ValueError(f"Metadata file {path}: 'title' must be between 3 and 100 characters")

    # Validate description
    if not isinstance(data["description"], str):
        raise ValueError(f"Metadata file {path}: 'description' must be a string")
    if len(data["description"]) < 10 or len(data["description"]) > 500:
        raise ValueError(f"Metadata file {path}: 'description' must be between 10 and 500 characters")

    # Validate severity
    if not isinstance(data["severity"], str):
        raise ValueError(f"Metadata file {path}: 'severity' must be a string")
    if data["severity"] not in ALLOWED_SEVERITIES:
        raise ValueError(f"Metadata file {path}: 'severity' must be one of {sorted(ALLOWED_SEVERITIES)}")

    # Validate provider
    if not isinstance(data["provider"], str):
        raise ValueError(f"Metadata file {path}: 'provider' must be a string")
    if data["provider"] not in ALLOWED_PROVIDERS:
        raise ValueError(f"Metadata file {path}: 'provider' must be one of {sorted(ALLOWED_PROVIDERS)}")

    # Validate category
    if not isinstance(data["category"], str):
        raise ValueError(f"Metadata file {path}: 'category' must be a string")
    if data["category"] not in ALLOWED_CATEGORIES:
        raise ValueError(f"Metadata file {path}: 'category' must be one of {sorted(ALLOWED_CATEGORIES)}")

    # Validate enabled
    if not isinstance(data["enabled"], bool):
        raise ValueError(f"Metadata file {path}: 'enabled' must be a boolean value")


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
