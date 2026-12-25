# Security Policy

Maintainer: **Daniel G. Cosenza from FNX Labs**.

## Supported Versions

Only the latest daily build of `dgcosenza/carbon` built from official `carbon-app/carbon` sources on Debian 13 (`trixie-slim`) with source-built NGINX and `ngx_brotli` is actively maintained and receives automated daily security rebuilds.

## Automated Vulnerability Scanning

Every build in GitHub Actions is scanned with **Trivy**, **Grype** (against the Syft SPDX SBOM), **Hadolint**, **Gitleaks**, **ShellCheck**, **Zizmor**, **CodeQL**, and **Dive**:

- **Hard gate:** Builds fail and block publication if Trivy (`--ignore-unfixed`, severities `UNKNOWN,LOW,MEDIUM,HIGH,CRITICAL`) or Grype (`--only-fixed --fail-on negligible`) detects any **fixable vulnerability of any severity** in OS packages or application dependencies.
- **Zero runtime Node.js:** Carbon is compiled and statically exported in an isolated builder stage; only static HTML, JS, CSS, and image assets enter the rootless NGINX runtime image.
- **Daily rebuilds:** Scheduled daily builds run with `--no-cache`, apply `apt-get update && apt-get -y upgrade`, and resolve the latest official upstream commit, stable NGINX release, and base image digests.
- **Unfixed advisories:** Advisories without an upstream vendor fix are tracked in CI artifacts (`trivy-report`) and resolved automatically once Debian Security or upstream publishes fixes.

## Reporting a Vulnerability

- **Container packaging, scripts, or CI issues:** Open a private security advisory via GitHub Security Advisories at [`dgcosenza/carbon-docker`](https://github.com/dgcosenza/carbon-docker/security/advisories/new).
- **Upstream `Carbon` issues:** Report directly to upstream at [`carbon-app/carbon`](https://github.com/carbon-app/carbon/blob/main/SECURITY.md).
