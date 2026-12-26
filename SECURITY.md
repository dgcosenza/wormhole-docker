# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest SHA-256-verified official Magic Wormhole release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/wormhole-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Magic Wormhole itself should also be reported upstream via <https://github.com/magic-wormhole/magic-wormhole/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and Python libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `wormhole` (`10001:10001`), verified with `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, with build compilers, `pip`, `setuptools`, and `wheel` removed from the final image.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Run with `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, mounting `/data` read-only (`:ro`) when sending files.
* For sensitive internal transfers, point `--relay-url` and `--transit-helper` (or `WORMHOLE_RELAY_URL` and `WORMHOLE_TRANSIT_HELPER`) to self-hosted relays.
