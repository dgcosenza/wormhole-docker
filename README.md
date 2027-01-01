# Magic Wormhole for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/wormhole-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/wormhole-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/wormhole-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/wormhole-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/wormhole-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/wormhole-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/wormhole-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/wormhole-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/wormhole-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/wormhole-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/wormhole-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/wormhole-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18727/badge)](https://www.bestpractices.dev/projects/18727)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fwormhole%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fwormhole%2Fsupply-chain.json)](https://github.com/dgcosenza/wormhole-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fwormhole%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/wormhole-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/wormhole-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/wormhole-docker?label=version&logo=github)](https://github.com/dgcosenza/wormhole-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/wormhole-docker?label=released&logo=github)](https://github.com/dgcosenza/wormhole-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/wormhole-docker?logo=github)](https://github.com/dgcosenza/wormhole-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/wormhole?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/wormhole)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/wormhole/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/wormhole)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/pkgs/container/wormhole)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/wormhole-docker/blob/main/LICENSE)
[![Upstream License: MIT](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/magic-wormhole/magic-wormhole/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/wormhole-docker?logo=github)](https://github.com/dgcosenza/wormhole-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Cloud, Docs & Files):** End-to-end PAKE-encrypted peer-to-peer CLI utility (Magic Wormhole) for sending files, directories, and text safely between machines using a short one-time passphrase.

A hardened, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Magic Wormhole](https://github.com/magic-wormhole/magic-wormhole) (`wormhole send` / `wormhole receive`) for end-to-end PAKE-encrypted file, directory, and text transfers between machines using short human-pronounceable codes. Built in a multi-stage isolated Python virtualenv with build compilers, headers, `pip`, `setuptools`, and `wheel` stripped from the runtime image. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/wormhole`](https://hub.docker.com/r/dgcosenza/wormhole)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/wormhole`](https://github.com/dgcosenza/wormhole-docker/pkgs/container/wormhole) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/wormhole`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/wormhole-docker`](https://github.com/dgcosenza/wormhole-docker)
- **Upstream Application:** [`magic-wormhole/magic-wormhole`](https://github.com/magic-wormhole/magic-wormhole) (`MIT`)

---

## Overview

`dgcosenza/wormhole` installs SHA-256-verified official releases of `magic-wormhole` into an isolated Python virtualenv (`/opt/wormhole`) on Debian 13 (`trixie-slim`) for `linux/amd64` and `linux/arm64`, then copies only `/opt/wormhole` into a minimal rootless runtime stage:

- **PAKE end-to-end encryption:** Uses SPAKE2 password-authenticated key exchange and NaCl SecretBox encryption so a short single-use wormhole code establishes an authenticated, high-entropy symmetric key without pre-shared credentials.
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`wormhole`) with `WORKDIR /data`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Minimal runtime surface:** Compilers, development headers, `pip`, `setuptools`, and `wheel` are excluded from the final image, keeping only `python3`, `ca-certificates`, `libffi8`, `libsodium23`, `libssl3t64`, `tzdata`, and `/opt/wormhole`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Magic Wormhole | `0.25.0` |
| Python | `3.13.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 58.6 MB, arm64: 58.2 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/wormhole@sha256:16e83efa2366b0d0adeb3fb098466014147c73c2efd4f182b4354355cadad983` |
| GHCR mirror | `ghcr.io/dgcosenza/wormhole@sha256:16e83efa2366b0d0adeb3fb098466014147c73c2efd4f182b4354355cadad983` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/wormhole@sha256:16e83efa2366b0d0adeb3fb098466014147c73c2efd4f182b4354355cadad983` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (27 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-137992` (+17 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/wormhole`), **GHCR** (`ghcr.io/dgcosenza/wormhole`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/wormhole`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/wormhole-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `0.25.0-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `0.25.0`) | Moving | Latest Debian 13 rebuild of that Magic Wormhole release. |
| `latest` | Moving | Latest verified Magic Wormhole build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/wormhole:0.25.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/wormhole:0.25.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/wormhole:0.25.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `wormhole --version`, `wormhole --help`, SPAKE2 PAKE + NaCl SecretBox round-trip, stripped pip/setuptools/wheel, and `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `wormhole --version`, `wormhole --help`, SPAKE2 PAKE + NaCl SecretBox round-trip, stripped pip/setuptools/wheel, and `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Send a File or Directory

```bash
docker run --rm -it \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -v "$PWD:/data:ro" \
  dgcosenza/wormhole:latest send file.txt
```

### Receive a File or Directory

```bash
docker run --rm -it \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -v "$PWD:/data" \
  dgcosenza/wormhole:latest receive
```

Note: When bind-mounting a host directory to `/data` for receiving, ensure the directory is writable by UID/GID `10001` or pass `--user "$(id -u):$(id -g)"`.

### Send a Short Text Message

```bash
docker run --rm -it \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  dgcosenza/wormhole:latest send --text "hello through the wormhole"
```

### Use Custom Self-Hosted Mailbox and Transit Relays

```bash
docker run --rm -it \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$PWD:/data:ro" \
  dgcosenza/wormhole:latest \
    --relay-url "wss://relay.example.invalid/v1" \
    --transit-helper "tcp:transit.example.invalid:4001" \
    send file.txt
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/wormhole-docker/blob/main/docker-compose.example.yml) for hardened `send` and `receive` Compose profiles:

```bash
docker compose -f docker-compose.example.yml --profile send run --rm wormhole-send send /data/file.txt
docker compose -f docker-compose.example.yml --profile receive run --rm wormhole-receive receive
```

---

## Configuration

### Paths & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/data` | `WORKDIR` & `VOLUME`, owner `wormhole:wormhole` (`10001:10001`) | Mount point for files sent or received |
| `WORMHOLE_RELAY_URL` | `wss://relay.magic-wormhole.io/v1` | Mailbox rendezvous relay URL (same as `--relay-url`) |
| `WORMHOLE_TRANSIT_HELPER` | `tcp:transit.magic-wormhole.io:4001` | Transit relay endpoint (same as `--transit-helper`) |
| `WORMHOLE_QR` | `1` | Set to `0` to suppress ASCII QR code output on `send` |
| `WORMHOLE_ACCEPT_FILE` | `0` | Set to `1` to accept incoming files without interactive confirmation |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/opt/wormhole/bin/wormhole", "--version"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/wormhole-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/wormhole:latest

gh attestation verify oci://ghcr.io/dgcosenza/wormhole:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/wormhole-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/wormhole-docker.git
cd wormhole-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/wormhole:local \
  .

./tests/smoke.sh dgcosenza/wormhole:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/wormhole-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Magic Wormhole (`MIT`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/wormhole-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Magic Wormhole upstream license](https://github.com/magic-wormhole/magic-wormhole/blob/master/LICENSE).
