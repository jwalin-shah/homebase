# Exposed signing key: retired

An Ed25519 key pair was committed in `.keys/` on 2026-07-27 (commit 20129de) and published. **It is compromised and must
never be used or trusted again.** Removing the files does not make it safe: it stays in the history and in any clone.

- Public key fingerprint (SHA-256 of the hex text in `public.key`, first 12 digits): `e25a67096a67`.
- No code in this repository loads `.keys/`. The service reads its keys from the files or values named by the
  `HOMEBASE_*_KEY_*` settings, outside the repository.
- Anything found trusting this public key must remove it. Anything it signed proves nothing.
- `scripts/check-no-private-keys.sh` runs in CI and in the pre-commit hook, and fails if a private key is tracked.
