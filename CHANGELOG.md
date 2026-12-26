# Changelog

All notable changes to `dgcosenza/wormhole` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.25.0] - 2026-12-26

### Automated Daily Build
- Verified components: Magic Wormhole `0.25.0`, Python `3.13.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (26 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/wormhole@sha256:e3085eaf43dd7b7528945a6ecdd2073f43184506029d5bf0b289b20f8b98bf87` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.25.0] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, rootless multi-arch (`linux/amd64`, `linux/arm64`) Magic Wormhole (`0.25.0`) image on Debian 13 (`trixie-slim`).
- Isolated runtime virtualenv (`/opt/wormhole`) with build tools, `pip`, `setuptools`, and `wheel` removed from the final stage.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
