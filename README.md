# Policy-as-code

This repository provides a lightweight, extensible policy-as-code (PaC) scaffold for AWS infrastructure controls. It is intended for public consumption and can be used by organizations to adopt policy-driven validation in their CI/CD pipelines.

## Overview

- `policies/` contains individual policy modules organized by AWS service.
- `lib/` contains shared helper functions used across policies.
- `.github/workflows/` includes automation for Rego formatting, linting, and policy tests.
- `scripts/validate_metadata.py` validates policy metadata files.
- `Makefile` provides shortcuts for local validation, linting, and testing.

## Rules for Using This Repository

1. Keep policies small and service-specific.
   - Each policy rule should live in its own folder under `policies/<service>/`.
   - Include a policy file, a corresponding test file, and metadata JSON.
2. Follow the naming convention.
   - Use `service_ruleid/` folders, where `ruleid` is a short rule identifier.
   - Keep Rego file names aligned with the folder name.
3. Write clear metadata.
   - Metadata files must include `id`, `title`, `description`, `severity`, `provider`, `category`, and `enabled`.
   - Use descriptive titles and categories so policies can be filtered and understood easily.
4. Validate before merging.
   - Run formatting, parsing, and tests locally or in CI before committing changes.
   - Use the included validation and test automation.

## How to Use

### Local setup

1. Install OPA:
   ```bash
   curl -L -o /usr/local/bin/opa https://openpolicyagent.org/downloads/latest/opa_linux_amd64
   chmod +x /usr/local/bin/opa
   ```
2. Install Python if not already available.

### Run formatting and parsing

```bash
make lint
```

This command formats Rego files and parses them to catch syntax errors.

### Run policy tests

```bash
make test
```

This command runs `opa test ./policies` across the policy tree.

### Validate policy metadata

```bash
make validate-metadata
```

This command checks that each `.json` metadata file includes required schema fields.

## Contribution Guidelines

- Add new policies under `policies/<service>/`.
- Keep tests deterministic and self-contained.
- Update metadata for new policy rules.
- Ensure GitHub workflows pass on pull requests.

## Intended Usage

Organizations can fork or copy this repository and extend it with their own policy rules. The structure is designed to support multi-team collaboration while making it easy to integrate with existing CI/CD systems.

