# Maintainer tasks for the write-good-docs skill. Run `just` to list them.
#
# Every task runs on the host by default. Set USE_CONTAINER_DEV to podman
# or docker, then run `just build-devcontainer` once, and tasks run inside
# the dev container (.devcontainer/Dockerfile) instead, which has Python
# 3.15, skill-validator and the other prerequisites.

set shell := ["bash", "-c"]

ENGINE := env_var_or_default("USE_CONTAINER_DEV", "")
image := "write-good-docs-dev"

# podman on an SELinux host needs the bind mount relabeled (`:z`).
_z := if ENGINE == "podman" { ":z" } else { "" }

# Run as the invoking user so files the container writes stay yours.
# HOME is set because that uid has no home directory in the image.
_user := (if ENGINE == "podman" { "--userns=keep-id " } else { "" }) + "--user $(id -u):$(id -g) -e HOME=/tmp "

# Prefix for running a command in the dev container, or nothing on the host.
wrapper := if ENGINE =~ '^(podman|docker)$' { ENGINE + " run --rm -v '" + justfile_directory() + ":/workspace" + _z + "' -w /workspace " + _user + image + " " } else { "" }

# List the tasks
default:
    @just --list

# Build the dev container image (needs USE_CONTAINER_DEV)
[group('container')]
build-devcontainer:
    @if [ -z "{{ ENGINE }}" ]; then \
        echo "Set USE_CONTAINER_DEV to podman or docker first."; \
        exit 1; \
    fi
    {{ ENGINE }} build -t {{ image }} -f .devcontainer/Dockerfile .

# Open a shell in the dev container (needs USE_CONTAINER_DEV)
[group('container')]
shell:
    @if [ -z "{{ ENGINE }}" ]; then \
        echo "Set USE_CONTAINER_DEV to podman or docker first."; \
        exit 1; \
    fi
    {{ ENGINE }} run -it --rm -v '{{ justfile_directory() }}:/workspace{{ _z }}' -w /workspace {{ _user }}{{ image }} bash

# Re-vendor TGDP templates from a release tag, e.g. `just sync v1.7.0`
[group('maintain')]
sync tag *args:
    {{ wrapper }}python3 maintainer/sync-references.py {{ tag }} {{ args }}

# Validate the skill with skill-validator (only the known warnings pass)
[group('check')]
validate:
    {{ wrapper }}python3 maintainer/validate.py

# Check the Python and shell scripts parse
[group('check')]
lint:
    {{ wrapper }}python3 -m py_compile maintainer/sync-references.py maintainer/validate.py evals/check_outputs.py
    {{ wrapper }}bash -n scripts/check-leftovers.sh

# Run every check
[group('check')]
check: lint validate

# Report TGDP scaffolding left in a draft, e.g. `just leftovers references/readme/template_readme.md README.md`
[group('check')]
leftovers template draft:
    {{ wrapper }}scripts/check-leftovers.sh {{ template }} {{ draft }}
