#!/usr/bin/env bash
set -euo pipefail

IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="carbon-smoke-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "==> Starting Carbon container (read-only rootfs, rootless UID 101, port 8080)"
docker run -d --name "$CTR" \
  --read-only \
  --tmpfs /tmp/nginx:uid=101,gid=101 \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE" >/dev/null

echo "==> Waiting for Docker HEALTHCHECK status=healthy"
for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

echo "==> Verifying PID 1 tini and non-root UID 101"
[ "$(docker exec "$CTR" cat /proc/1/comm)" = "tini" ]
[ "$(docker exec "$CTR" id -u)" = "101" ]

echo "==> Verifying HTTP 200 on /, /about, /embed and HTML markers"
INDEX_HTML="$(docker exec "$CTR" curl -fsS http://127.0.0.1:8080/)"
grep -q "Carbon" <<< "$INDEX_HTML"
grep -q "/_next/static/" <<< "$INDEX_HTML"

ABOUT_CODE="$(docker exec "$CTR" curl -sS -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/about)"
[ "$ABOUT_CODE" = "200" ]
ABOUT_HTML="$(docker exec "$CTR" curl -fsS http://127.0.0.1:8080/about)"
grep -qi "Carbon" <<< "$ABOUT_HTML"

EMBED_CODE="$(docker exec "$CTR" curl -sS -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/embed)"
[ "$EMBED_CODE" = "200" ]

echo "==> Verifying referenced /_next/static/ assets return HTTP 200"
ASSET_PATH="$(grep -oE '/_next/static/[^"'\'' <>]+\.(js|css)' <<< "$INDEX_HTML" | sed -n '1p')"
test -n "$ASSET_PATH"
ASSET_CODE="$(docker exec "$CTR" curl -sS -o /dev/null -w '%{http_code}' "http://127.0.0.1:8080${ASSET_PATH}")"
[ "$ASSET_CODE" = "200" ]
echo "Verified static asset: ${ASSET_PATH} (HTTP ${ASSET_CODE})"

echo "==> Verifying security headers, Brotli, and Gzip compression"
HEADERS="$(docker exec "$CTR" curl -fsSI http://127.0.0.1:8080/ | tr -d '\r')"
grep -qi '^x-content-type-options: nosniff$' <<< "$HEADERS"
grep -qi '^x-frame-options: SAMEORIGIN$' <<< "$HEADERS"

BR_HDR="$(docker exec "$CTR" curl -fsSI -H 'Accept-Encoding: br' "http://127.0.0.1:8080${ASSET_PATH}" | tr -d '\r')"
grep -qi '^content-encoding: br$' <<< "$BR_HDR"

GZ_HDR="$(docker exec "$CTR" curl -fsSI -H 'Accept-Encoding: gzip' "http://127.0.0.1:8080${ASSET_PATH}" | tr -d '\r')"
grep -qi '^content-encoding: gzip$' <<< "$GZ_HDR"

echo "==> Negative healthcheck test (stopped nginx)"
if docker run --rm --entrypoint /usr/local/bin/carbon-healthcheck "$IMAGE"; then
  echo "ERROR: healthcheck passed with nginx stopped!" >&2
  exit 1
fi

echo "==> Carbon smoke test PASSED."
