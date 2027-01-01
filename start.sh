#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
NODE_BIN="$(readlink -f "$(command -v node)")"
CERT="$SCRIPT_DIR/certs/localhost.pem"

# Each user gets their own key. Runs before sudo so the file belongs to you.
if [ ! -s "$CERT" ]; then
  echo "Generating a private TLS certificate in $CERT"
  (
    umask 077
    mkdir -p "$SCRIPT_DIR/certs"
    TMP="$(mktemp -d "$SCRIPT_DIR/certs/tmp.XXXXXX")"
    trap 'rm -rf "$TMP"' EXIT
    cat > "$TMP/openssl.cnf" <<'CNF'
[req]
distinguished_name = dn
x509_extensions = ext
prompt = no
[dn]
CN = manuals.playstation.net
[ext]
basicConstraints = critical,CA:FALSE
subjectAltName = DNS:manuals.playstation.net,DNS:localhost
CNF
    openssl req -x509 -newkey rsa:2048 -nodes -sha256 -days 3650 \
      -config "$TMP/openssl.cnf" -keyout "$TMP/key.pem" -out "$TMP/cert.pem"
    cat "$TMP/cert.pem" "$TMP/key.pem" > "$TMP/localhost.pem"
    mv "$TMP/localhost.pem" "$CERT"
  )
fi

exec sudo "$NODE_BIN" "$SCRIPT_DIR/tools/host.js" --root "$SCRIPT_DIR" --cert "$CERT" "$@"
