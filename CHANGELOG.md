# Changelog

All notable changes to `dgcosenza/wormhole` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.25.0] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, rootless multi-arch (`linux/amd64`, `linux/arm64`) Magic Wormhole (`0.25.0`) image on Debian 13 (`trixie-slim`).
- Isolated runtime virtualenv (`/opt/wormhole`) with build tools, `pip`, `setuptools`, and `wheel` removed from the final stage.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
