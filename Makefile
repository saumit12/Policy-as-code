PYTHON ?= python3
OPA ?= opa

.PHONY: lint test validate-metadata

lint:
	$(OPA) fmt -w .
	find . -type f -name '*.rego' | xargs $(OPA) parse

test:
	$(OPA) test ./policies

validate-metadata:
	$(PYTHON) scripts/validate_metadata.py
