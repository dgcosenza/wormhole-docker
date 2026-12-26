#!/usr/bin/env bash
# Smoke test for dgcosenza/wormhole.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Non-root UID/GID 10001, default ENTRYPOINT/CMD (--help), --version matching
#      EXPECTED_VERSION, subcommand help, PAKE (SPAKE2) + NaCl SecretBox round-trip,
#      removal of pip/setuptools/wheel from /opt/wormhole, and /data writability.
#   2. Docker HEALTHCHECK reports healthy under --network none --read-only --cap-drop ALL.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/wormhole:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-wormhole-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify default ENTRYPOINT/CMD under --network none --read-only --cap-drop ALL"
HELP_OUT="$(docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE")"
grep -qF "Usage: wormhole" <<< "$HELP_OUT"
grep -qF "send" <<< "$HELP_OUT"
grep -qF "receive" <<< "$HELP_OUT"

echo "== 2. Verify rootless UID/GID 10001, version, PAKE/NaCl crypto round-trip, and stripped build tooling"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /data:uid=10001,gid=10001,size=16m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/data"

    VER_OUT="$(wormhole --version)"
    echo "$VER_OUT"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$VER_OUT" | grep -qF "magic-wormhole ${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$VER_OUT" | grep -qE "magic-wormhole [0-9]+\.[0-9]+\.[0-9]+"
    fi

    wormhole send --help >/dev/null
    wormhole receive --help >/dev/null

    # Malformed transit-helper must fail fast before any network activity.
    if wormhole --transit-helper "invalid-hint" send --text "smoke" >/dev/null 2>&1; then
      echo "ERROR: malformed --transit-helper was unexpectedly accepted" >&2
      exit 1
    fi

    # Verify pip, setuptools, and wheel are absent from the runtime virtualenv.
    test ! -e /opt/wormhole/bin/pip
    test ! -e /opt/wormhole/bin/pip3
    for pkg in pip setuptools wheel; do
      if /opt/wormhole/bin/python -c "import ${pkg}" >/dev/null 2>&1; then
        echo "ERROR: build package ${pkg} must not be installed in runtime image" >&2
        exit 1
      fi
    done

    # Verify PAKE (SPAKE2), PyNaCl, cryptography, Twisted TLS, Autobahn, QR, and zipstream-ng.
    /opt/wormhole/bin/python - <<"PY"
import pathlib
import spake2
import nacl.secret
import nacl.utils
import cryptography.hazmat.primitives.ciphers
import twisted.internet.ssl
import autobahn.twisted.websocket
import qrcode
import zipstream
import wormhole
from wormhole._wordlist import PGPWordList

wl = PGPWordList()
code = wl.choose_words(2)
assert "-" in code, f"unexpected code format: {code}"

pw = code.encode("utf-8")
alice = spake2.SPAKE2_Symmetric(pw)
bob = spake2.SPAKE2_Symmetric(pw)
msg_a = alice.start()
msg_b = bob.start()
key_a = alice.finish(msg_b)
key_b = bob.finish(msg_a)
assert key_a == key_b and len(key_a) == 32, "SPAKE2 key agreement failed"

box_a = nacl.secret.SecretBox(key_a)
box_b = nacl.secret.SecretBox(key_b)
plaintext = b"magic-wormhole hardened container smoke payload"
ct = box_a.encrypt(plaintext, nacl.utils.random(nacl.secret.SecretBox.NONCE_SIZE))
assert box_b.decrypt(ct) == plaintext, "NaCl SecretBox round-trip failed"

out = pathlib.Path("/data/smoke-check.txt")
out.write_bytes(plaintext)
assert out.read_bytes() == plaintext
out.unlink()
print(f"PAKE + NaCl + /data write check passed (version={wormhole.__version__}, sample_code={code})")
PY
  '

echo "== 3. Verify Docker HEALTHCHECK under --network none --read-only --cap-drop ALL"
docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /data:uid=10001,gid=10001,size=16m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  --entrypoint sleep \
  "$IMAGE" 90 >/dev/null

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "10001"
echo "Smoke test passed."
