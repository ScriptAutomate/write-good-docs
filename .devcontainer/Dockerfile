# Dev container for maintaining the write-good-docs skill: Python 3.15
# (the sync script and eval checker use only the standard library),
# skill-validator, just and git. Build it with `just build-devcontainer`.
FROM mcr.microsoft.com/devcontainers/python:3.15-trixie

# Versions deliberately unpinned (hadolint DL3008): the base tag is
# rolling, so pinned apt versions would break as trixie rotates them.
# hadolint ignore=DL3008
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends just git curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# skill-validator, at the version in skill-validator-version. The release
# archive is checked against the release's own checksums file before it's
# unpacked. Installed to /usr/local/bin so any user the container runs as
# can reach it.
COPY .devcontainer/skill-validator-version /tmp/skill-validator-version
RUN set -eu; \
    tag="$(cat /tmp/skill-validator-version)"; \
    ver="${tag#v}"; \
    arch="$(dpkg --print-architecture)"; \
    tarball="skill-validator_${ver}_linux_${arch}.tar.gz"; \
    sums="skill-validator_${ver}_checksums.txt"; \
    base="https://github.com/agent-ecosystem/skill-validator/releases/download/${tag}"; \
    cd /tmp; \
    curl -fsSLO "${base}/${tarball}"; \
    curl -fsSLO "${base}/${sums}"; \
    grep " ${tarball}\$" "${sums}" | sha256sum -c -; \
    tar -xzf "${tarball}" -C /usr/local/bin skill-validator; \
    rm -f "${tarball}" "${sums}" /tmp/skill-validator-version; \
    skill-validator --version
