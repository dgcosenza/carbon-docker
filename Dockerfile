# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG NODE_BASE=node:22-trixie-slim@sha256:45721e27b64d8e502e2f73c1662ecc4ec1e21da6c750402cbff7b508b4e42298
ARG NGINX_VERSION=1.30.9
ARG NGX_BROTLI_COMMIT=53e0fb55f250f48fe80c0ddbf6c0f7103cdbaae1
ARG CARBON_VERSION=4.9.10
ARG CARBON_COMMIT=3e9efcc506bdccb6d3834f66f30f8e883f80e49d

# ---- Stage 1: compile official NGINX stable + ngx_brotli from source ----
FROM ${DEBIAN_BASE} AS nginx-builder
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG NGINX_VERSION
ARG NGX_BROTLI_COMMIT
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get -y upgrade; \
    apt-get install -y --no-install-recommends \
      build-essential \
      ca-certificates \
      curl \
      dpkg-dev \
      git \
      libbrotli-dev \
      libpcre2-dev \
      libssl-dev \
      zlib1g-dev; \
    rm -rf /var/lib/apt/lists/*; \
    curl -fsSLo /src/nginx.tar.gz "https://nginx.org/download/nginx-${NGINX_VERSION}.tar.gz"; \
    tar -xzf /src/nginx.tar.gz -C /src; \
    mv "/src/nginx-${NGINX_VERSION}" /src/nginx; \
    git init /src/ngx_brotli; \
    git -C /src/ngx_brotli remote add origin https://github.com/google/ngx_brotli.git; \
    git -C /src/ngx_brotli fetch --depth 1 origin "${NGX_BROTLI_COMMIT}"; \
    git -C /src/ngx_brotli checkout --detach FETCH_HEAD; \
    test "$(git -C /src/ngx_brotli rev-parse HEAD)" = "${NGX_BROTLI_COMMIT}"; \
    mkdir -p /src/ngx_brotli/deps/brotli/c; \
    ln -s /usr/include /src/ngx_brotli/deps/brotli/c/include; \
    ln -s "/usr/lib/$(dpkg-architecture -qDEB_HOST_MULTIARCH)" /src/ngx_brotli/deps/brotli/out

WORKDIR /src/nginx

RUN set -eux; \
    ./configure \
      --prefix=/etc/nginx \
      --sbin-path=/usr/sbin/nginx \
      --conf-path=/etc/nginx/nginx.conf \
      --error-log-path=/dev/stderr \
      --http-log-path=/dev/stdout \
      --pid-path=/tmp/nginx/nginx.pid \
      --lock-path=/tmp/nginx/nginx.lock \
      --http-client-body-temp-path=/tmp/nginx/client_body \
      --http-proxy-temp-path=/tmp/nginx/proxy \
      --http-fastcgi-temp-path=/tmp/nginx/fastcgi \
      --http-uwsgi-temp-path=/tmp/nginx/uwsgi \
      --http-scgi-temp-path=/tmp/nginx/scgi \
      --user=nginx \
      --group=nginx \
      --with-threads \
      --with-file-aio \
      --with-pcre-jit \
      --with-http_ssl_module \
      --with-http_v2_module \
      --with-http_realip_module \
      --with-http_gunzip_module \
      --with-http_gzip_static_module \
      --add-module=/src/ngx_brotli; \
    make -j"$(nproc)"; \
    make DESTDIR=/out install; \
    strip /out/usr/sbin/nginx

# ---- Stage 2: build 100% static Carbon web bundle (zero Node.js in runtime) ----
FROM --platform=$BUILDPLATFORM ${NODE_BASE} AS carbon-builder
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG CARBON_COMMIT
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /build/src

COPY scripts/next.config.static.js /build/next.config.static.js

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates git; \
    rm -rf /var/lib/apt/lists/*; \
    git init /build/src; \
    git -C /build/src remote add origin https://github.com/carbon-app/carbon.git; \
    git -C /build/src fetch --depth 1 origin "${CARBON_COMMIT}"; \
    git -C /build/src checkout --detach FETCH_HEAD; \
    test "$(git -C /build/src rev-parse HEAD)" = "${CARBON_COMMIT}"; \
    rm -rf pages/api 'pages/[id].js' 'pages/embed/[id].js'; \
    node -e ' \
      const fs = require("fs"); \
      const pkg = JSON.parse(fs.readFileSync("package.json", "utf8")); \
      delete pkg.dependencies["chrome-aws-lambda"]; \
      delete pkg.dependencies["puppeteer-core"]; \
      delete pkg.devDependencies; \
      delete pkg.husky; \
      delete pkg["lint-staged"]; \
      fs.writeFileSync("package.json", JSON.stringify(pkg, null, 2) + "\n"); \
    '; \
    cp /build/next.config.static.js /build/src/next.config.js; \
    CYPRESS_INSTALL_BINARY=0 HUSKY_SKIP_INSTALL=1 PUPPETEER_SKIP_DOWNLOAD=true \
      npm install --no-audit --no-fund --legacy-peer-deps; \
    NODE_OPTIONS="--openssl-legacy-provider" NEXT_TELEMETRY_DISABLED=1 npx next build; \
    NODE_OPTIONS="--openssl-legacy-provider" NEXT_TELEMETRY_DISABLED=1 npx next export -o /build/out; \
    test -f /build/out/index.html; \
    test -f /build/out/about.html; \
    test -f /build/out/embed.html; \
    test -d /build/out/_next/static

# ---- Stage 3: hardened, rootless Debian 13 + source-built NGINX static runtime ----
FROM ${DEBIAN_BASE} AS runtime-root
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y upgrade; \
    apt-get install -y --no-install-recommends \
      ca-certificates \
      curl \
      libbrotli1 \
      libpcre2-8-0 \
      libssl3t64 \
      tini \
      tzdata \
      zlib1g; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/*; \
    groupadd --gid 101 nginx; \
    useradd --uid 101 --gid 101 --home-dir /nonexistent --shell /usr/sbin/nologin --comment 'NGINX service user' nginx; \
    mkdir -p /etc/nginx /usr/share/nginx/html \
      /tmp/nginx/client_body /tmp/nginx/proxy /tmp/nginx/fastcgi /tmp/nginx/uwsgi /tmp/nginx/scgi; \
    chown -R 101:101 /tmp/nginx

COPY --from=nginx-builder /out/usr/sbin/nginx /usr/sbin/nginx
COPY --from=nginx-builder /out/etc/nginx/mime.types /etc/nginx/mime.types
COPY --from=carbon-builder /build/out /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/carbon-healthcheck

RUN set -eux; \
    if ldd /usr/sbin/nginx | grep -q "not found"; then exit 1; fi; \
    /usr/sbin/nginx -V; \
    /usr/sbin/nginx -t -c /etc/nginx/nginx.conf; \
    rm -f /tmp/nginx/nginx.pid

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG CARBON_VERSION
ARG CARBON_COMMIT
ARG NGINX_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/carbon-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV TZ=Etc/UTC

EXPOSE 8080

USER 101:101

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/usr/local/bin/carbon-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["nginx", "-g", "daemon off;"]

LABEL org.opencontainers.image.title="Carbon (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Carbon (carbon.now.sh) source-code image generator built as a static web bundle on Debian 13 (trixie-slim) + source-built NGINX with Brotli, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/carbon" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${CARBON_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.carbon.upstream_version="${CARBON_VERSION}" \
      io.github.dgcosenza.carbon.upstream_commit="${CARBON_COMMIT}" \
      io.github.dgcosenza.nginx.version="${NGINX_VERSION}"
