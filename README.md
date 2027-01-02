# Carbon - Hardened Debian 13 (trixie-slim) Source-Code Image Generator

[![Daily CI](https://github.com/dgcosenza/carbon-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/carbon-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/carbon-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/carbon-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/carbon-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/carbon-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/carbon-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/carbon-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/carbon-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/carbon-docker/actions/workflows/static-security.yml)
[![CodeQL SAST](https://github.com/dgcosenza/carbon-docker/actions/workflows/codeql.yml/badge.svg)](https://github.com/dgcosenza/carbon-docker/actions/workflows/codeql.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/carbon-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/carbon-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18706/badge)](https://www.bestpractices.dev/projects/18706)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcarbon%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/carbon-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcarbon%2Fsupply-chain.json)](https://github.com/dgcosenza/carbon-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcarbon%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/carbon-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/carbon-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/carbon-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/carbon-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/carbon-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/carbon-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/carbon-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/carbon-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/carbon-docker?label=version&logo=github)](https://github.com/dgcosenza/carbon-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/carbon-docker?label=released&logo=github)](https://github.com/dgcosenza/carbon-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/carbon-docker?logo=github)](https://github.com/dgcosenza/carbon-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/carbon?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/carbon)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/carbon/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/carbon)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/carbon-docker/pkgs/container/carbon)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/carbon-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/carbon-app/carbon/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/carbon-docker?logo=github)](https://github.com/dgcosenza/carbon-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (DevOps, Git & Tooling):** Self-hosted Carbon web app for generating clean, syntax-highlighted source code screenshots for documentation, talks, blogs, and social posts.

A hardened, rootless, read-only-rootfs-compatible **Carbon** (`carbon.now.sh`) source-code image generator built as a 100% static web bundle from official upstream source and served by source-built **NGINX + `ngx_brotli`** on **Debian 13 (`trixie-slim`)** (zero Node.js in runtime), maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/carbon`](https://hub.docker.com/r/dgcosenza/carbon)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/carbon`](https://github.com/dgcosenza/carbon-docker/pkgs/container/carbon) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/carbon`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/carbon-docker`](https://github.com/dgcosenza/carbon-docker)

## Overview

`dgcosenza/carbon` packages the interactive **Carbon** (`carbon-app/carbon`) code screenshot studio as a self-hosted static web application on unprivileged port `8080/tcp`. It compiles and statically exports the Next.js frontend in an isolated Node.js builder stage (omitting legacy Vercel serverless API routes and headless browser dependencies) and copies only the static HTML, JS, CSS, and brand assets into a hardened rootless `debian:trixie-slim` + source-built NGINX (`ngx_brotli`) runtime with security headers, Brotli and Gzip compression, `/healthz` liveness endpoint, and `tini` PID 1. CodeMirror syntax highlighting, themes, fonts, and client-side PNG/SVG export run directly in the browser.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Carbon | `4.9.10` |
| NGINX | `1.30.9` |
| ngx_brotli | `53e0fb5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 39.3 MB, arm64: 122.8 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/carbon@sha256:0c7f0f2786f159f7f161193e393611ac94a49fd5104c6a7267260022d9d0d905` |
| GHCR mirror | `ghcr.io/dgcosenza/carbon@sha256:0c7f0f2786f159f7f161193e393611ac94a49fd5104c6a7267260022d9d0d905` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/carbon@sha256:0c7f0f2786f159f7f161193e393611ac94a49fd5104c6a7267260022d9d0d905` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/carbon`), **GHCR** (`ghcr.io/dgcosenza/carbon`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/carbon`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `4.9.10`) | Moving | Latest verified build for that Carbon version. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays at 05:12 UTC. See the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Read-only rootfs rootless UID 101 HTTP + asset + Brotli/Gzip + header smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Read-only rootfs rootless UID 101 HTTP + asset + Brotli/Gzip + header smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

```bash
docker run -d --name carbon --restart unless-stopped \
  --read-only --tmpfs /tmp/nginx:uid=101,gid=101 \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -p 127.0.0.1:8080:8080 \
  dgcosenza/carbon:latest
```

Open `http://127.0.0.1:8080/`.

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/carbon-docker/blob/main/docker-compose.example.yml).

## Configuration

Carbon runs as a stateless client-side web application: editor settings live in browser `localStorage`, and PNG/SVG exports are generated locally in the browser without server-side headless browsers.

| Setting | Value |
| --- | --- |
| Port | `8080/tcp` (unprivileged internal NGINX listener) |
| User | `nginx` (`UID/GID 101:101`, zero Linux capabilities required) |
| Volumes | None required (mount `/tmp/nginx` as tmpfs when using `read_only: true`) |
| Routes | `/` (editor), `/about`, `/embed`, `/healthz` |
| `TZ` | `Etc/UTC` |

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD ["/usr/local/bin/carbon-healthcheck"]
```

Probes `http://127.0.0.1:8080/healthz` and verifies HTTP `200` with body `OK`. Tested on `amd64` and `arm64`; do not disable in Compose.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/carbon-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/carbon:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/carbon:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/carbon:latest)

gh attestation verify oci://ghcr.io/dgcosenza/carbon:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated by **Trivy** (`UNKNOWN` to `CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Zero runtime Node.js or headless browsers:** Only compiled static assets and minimal source-built NGINX + `ngx_brotli` enter the final image, completely eliminating legacy Next.js/Puppeteer runtime CVEs.
- **Rootless & read-only rootfs ready:** Runs as UID/GID `101:101` on port `8080` with `cap_drop: ALL`, `no-new-privileges`, `server_tokens off`, `nosniff`, `SAMEORIGIN`, `Referrer-Policy`, and `Permissions-Policy`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/carbon-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/carbon:local .
./tests/smoke.sh dgcosenza/carbon:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/carbon-docker/blob/main/.github/workflows/daily.yml) runs daily at **02:29 UTC** with `--no-cache`: resolves the latest `carbon-app/carbon` commit on `main`, stable NGINX 1.30.x release, and `debian:trixie-slim` / `node:22-trixie-slim` digests; rebuilds NGINX + `ngx_brotli` and the static Carbon bundle; runs smoke, Dive, Trivy, and Grype gates on `amd64` and `arm64`; publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry; syncs docs and Docker Hub overview; and manages a single `ci-failure` issue.

## Design Decisions

- **100% static export over Next.js SSR:** Eliminates Node.js, `next`, `puppeteer-core`, and `chrome-aws-lambda` from the runtime image, cutting attack surface and image size dramatically while keeping the full interactive editor and client-side PNG/SVG export intact.
- **Source-built NGINX 1.30 + `ngx_brotli` on Debian 13:** Delivers up-to-date NGINX security patches with native Brotli and Gzip compression on minimal Debian 13 libraries.
- **Rootless port 8080 (`UID 101`):** Runs with `--cap-drop ALL` and zero elevated Linux capabilities.

## License

- **Packaging, configs, workflows, and documentation (`packaging: MIT`):** [MIT License](https://github.com/dgcosenza/carbon-docker/blob/main/LICENSE), copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream `carbon-app/carbon` (`upstream: MIT`):** [MIT License](https://github.com/carbon-app/carbon/blob/main/LICENSE). See [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/carbon-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream: [Carbon](https://github.com/carbon-app/carbon).
