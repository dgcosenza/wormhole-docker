# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG WORMHOLE_VERSION=0.25.0
ARG WORMHOLE_WHL_URL="https://files.pythonhosted.org/packages/2d/2f/e4be622a44f37db6a9f2c77f40a30b0e08df10c288ab37b87ab192cfb08e/magic_wormhole-0.25.0-py3-none-any.whl"
ARG WORMHOLE_WHL_SHA256="6b47a24f300a6af41b33b9ff2d6bb7d4db2e43fcb2d85f5942d6fa43a1cc24ae"

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/wormhole-docker"

# ---- Stage 1: build isolated Magic Wormhole virtualenv on Debian 13 --------
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG WORMHOLE_VERSION
ARG WORMHOLE_WHL_URL
ARG WORMHOLE_WHL_SHA256

WORKDIR /build

# hadolint ignore=DL3013
RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        libffi-dev \
        libsodium-dev \
        libssl-dev \
        pkg-config \
        python3 \
        python3-dev \
        python3-venv; \
    rm -rf /var/lib/apt/lists/*; \
    python3 -m venv /opt/wormhole; \
    /opt/wormhole/bin/pip install --no-cache-dir --upgrade pip setuptools wheel; \
    USE_WHL=false; \
    case "${WORMHOLE_WHL_URL}" in \
        *"magic_wormhole-${WORMHOLE_VERSION}-"*) \
            if [ -n "${WORMHOLE_WHL_SHA256}" ]; then USE_WHL=true; fi ;; \
    esac; \
    if [ "${USE_WHL}" = "true" ]; then \
        WHL_FILE="/tmp/magic_wormhole-${WORMHOLE_VERSION}-py3-none-any.whl"; \
        curl --retry 4 --retry-delay 5 --retry-all-errors --connect-timeout 15 --max-time 120 -fsSL "${WORMHOLE_WHL_URL}" -o "${WHL_FILE}"; \
        printf '%s  %s\n' "${WORMHOLE_WHL_SHA256}" "${WHL_FILE}" | sha256sum -c -; \
        /opt/wormhole/bin/pip install --no-cache-dir "${WHL_FILE}"; \
        rm -f "${WHL_FILE}"; \
    else \
        /opt/wormhole/bin/pip install --no-cache-dir "magic-wormhole==${WORMHOLE_VERSION}"; \
    fi; \
    install -d /opt/notices; \
    LICENSE_FILE="$(find /opt/wormhole/lib -path '*magic_wormhole*.dist-info/*' -name 'LICENSE*' | head -n 1)"; \
    if [ -n "${LICENSE_FILE}" ]; then \
        install -m 0644 "${LICENSE_FILE}" /opt/notices/MAGIC-WORMHOLE-LICENSE; \
    else \
        curl --retry 4 --retry-delay 5 --retry-all-errors --connect-timeout 15 --max-time 120 -fsSL \
            "https://raw.githubusercontent.com/magic-wormhole/magic-wormhole/${WORMHOLE_VERSION}/LICENSE" \
            -o /opt/notices/MAGIC-WORMHOLE-LICENSE; \
        chmod 0644 /opt/notices/MAGIC-WORMHOLE-LICENSE; \
    fi; \
    /opt/wormhole/bin/pip uninstall -y pip setuptools wheel; \
    rm -rf /opt/wormhole/bin/pip* \
           /opt/wormhole/lib/python*/site-packages/pip* \
           /opt/wormhole/lib/python*/site-packages/setuptools* \
           /opt/wormhole/lib/python*/site-packages/wheel* \
           /opt/wormhole/lib/python*/site-packages/pkg_resources \
           /opt/wormhole/lib/python*/site-packages/_distutils_hack; \
    find /opt/wormhole/lib/python*/site-packages \
        \( -path '*/twisted/*/test' -o -path '*/twisted/test' -o -path '*/autobahn/*/test' -o -path '*/wormhole/test' -o -path '*/txtorcon/test' \) \
        -type d -exec rm -rf {} +; \
    /opt/wormhole/bin/python -c 'import pathlib, re; hdr = "-" * 5 + "BEGIN OPENSSH PRIVATE KEY" + "-" * 5; ftr = "-" * 5 + "END OPENSSH PRIVATE KEY" + "-" * 5; pat = re.compile(re.escape(hdr) + r".*?" + re.escape(ftr), re.S); [p.write_text(pat.sub("[example key redacted]", p.read_text(encoding="utf-8")), encoding="utf-8") for p in pathlib.Path("/opt/wormhole/lib").glob("python*/site-packages/autobahn/wamp/cryptosign.py")]'; \
    find /opt/wormhole -type d -name '__pycache__' -exec rm -rf {} +

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        libffi8 \
        libsodium23 \
        libssl3t64 \
        python3 \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/cache/apt/archives/*; \
    groupadd --gid 10001 wormhole; \
    useradd --uid 10001 --gid 10001 --home-dir /data --no-create-home --shell /usr/sbin/nologin wormhole; \
    install -d -o 10001 -g 10001 -m 0755 /data

COPY --from=builder /opt/wormhole/ /opt/wormhole/
COPY --from=builder /opt/notices/ /usr/share/doc/wormhole-notices/

RUN set -eux; \
    ln -sf /opt/wormhole/bin/wormhole /usr/local/bin/wormhole; \
    /opt/wormhole/bin/wormhole --version; \
    /opt/wormhole/bin/python -c "import wormhole, spake2, nacl.secret, cryptography.hazmat.primitives.ciphers, twisted.internet.ssl, autobahn.twisted.websocket; print('runtime-check-ok')"

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG WORMHOLE_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/opt/wormhole/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HOME=/data \
    TZ=Etc/UTC

WORKDIR /data
VOLUME /data

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/opt/wormhole/bin/wormhole", "--version"]

ENTRYPOINT ["wormhole"]
CMD ["--help"]

LABEL org.opencontainers.image.title="Magic Wormhole (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Magic Wormhole PAKE-encrypted file and text transfer image on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/wormhole" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${WORMHOLE_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.wormhole.upstream_version="${WORMHOLE_VERSION}"
