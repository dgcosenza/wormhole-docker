# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following third-party open-source software under their respective upstream licenses:

## Upstream Application

- **Magic Wormhole** (`magic-wormhole/magic-wormhole`)
  - Project URL: https://github.com/magic-wormhole/magic-wormhole
  - License: `MIT` (https://github.com/magic-wormhole/magic-wormhole/blob/master/LICENSE)

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`python3`, `ca-certificates`, `libffi8`, `libsodium23`, `libssl3t64`, `tzdata`, and glibc runtime) and Python runtime dependencies (`spake2`, `PyNaCl`, `cryptography`, `Twisted`, `autobahn`, `txtorcon`, `click`, `tqdm`, `humanize`, `qrcode`, `zipstream-ng`, `iterable-io`, and transitive libraries): Various open-source licenses (MIT, Apache-2.0, BSD, ISC, PSF-2.0, GPL, LGPL); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
