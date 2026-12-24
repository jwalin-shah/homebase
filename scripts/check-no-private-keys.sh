#!/bin/bash
# Fails if a tracked file is a private key, by name or by content. It names files and never prints their content.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
found=$( {
  git ls-files | grep -iE '(^|/)\.keys/|\.(pem|key|priv|p12|pfx)$|(^|/)id_(rsa|ed25519|ecdsa)$' || true
  git grep --cached -lIE -e '-----BEGIN [A-Z ]*PRIVATE KEY-----' || true
  git grep --cached -lIE -e '^[0-9a-fA-F]{128}$' || true   # a raw Ed25519 private key in hex, the shape once committed here
} | sort -u)
if [ -n "$found" ]; then
  echo "Private key material is tracked. Remove it and replace the key:" >&2
  echo "$found" >&2
  exit 1
fi
echo "no tracked private keys"
