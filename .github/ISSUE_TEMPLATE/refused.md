---
name: My receipt is refused
about: A receipt or file you expected to verify is refused
labels: refused
---

**The command and its output.** The exact `quarter-receipt verify` (or Python verifier) command, and the
`{"valid": false, "error": "..."}` line it printed.

**A redacted sample.** The receipt JSON with any real account number, counterparty name or memo removed. The
signature, key and hashes are not secret and help us reproduce it. Never paste a real account number.

**What you expected.** Which key you pinned, whether you passed `--result` and `--log`, and where the receipt and
the public key came from.

**Your system.** OS, `python3 --version` (Python verifier) and the commit or version.
