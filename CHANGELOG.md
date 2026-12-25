# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [4.9.10] - 2026-12-25

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) + source-built NGINX `1.30.9` + `ngx_brotli` static Carbon `4.9.10` image with rootless execution (`UID 101`, port `8080`), read-only rootfs compatibility, CI-verified `/healthz` healthcheck, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
