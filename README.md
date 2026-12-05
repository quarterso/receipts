# Quarter Receipts

Did this result really come from that key, over those records? Sign a check's answer once, and anyone can verify it
offline, with no network and no access to your data. For anyone who publishes a financial answer and wants it to be
checkable later.

## Run it in 60 seconds

The binary ships on the GitHub release (see "Verify a download" below). To run it straight from a checkout, build it
and verify the committed test vector, offline, with both the Rust command and the standard-library Python verifier:

```sh
cargo build --locked
sh examples/receipts/run.sh
```

You should see exactly:

```text
receipts: ok (both verifiers accept the vector; a tampered receipt and a wrong result are refused)
```

The example verifies a signed receipt against its result and its log, then shows that a one-digit change to the
signature, and the same receipt checked against a different result, are both refused.

## Your own files

The crate builds one program, `quarter-receipt`, with three commands:

```sh
quarter-receipt keygen key           # write a signing key only you can read; prints the public key
quarter-receipt issue --key key ...  # sign a result file and the hashes of the records it rests on
quarter-receipt verify RECEIPT --key PUBLIC_KEY --result RESULT --log LOG   # check a receipt offline
```

Run `quarter-receipt help` for the options. A verifier needs three things and no network: the receipt, the result it
names, and the public key you expect. Always pass the key you expect with `--key`; without it, a receipt signed by
any key verifies. A second verifier, in standard-library Python, is in `verifiers/python`.

## What it answers and what it refuses

`verify` prints one line of JSON and sets its exit code:

- **`{"valid": true, ...}`, exit 0.** The key signed exactly this statement; if you passed `--result`, the result
  hashes to the one the receipt names; if the receipt carries a log proof and you passed `--log`, it was in the
  signed log.
- **`{"valid": false, "error": "..."}`, exit 1.** Something did not check out, or the input was refused: a broken
  signature, the wrong key, a result that does not match, a tampered log, or a malformed receipt. The `error` says
  which. (`verify` uses exit 0 and 1 only; it does not yet separate a refusal as exit 2 the way the other tools do.
  See "Not done yet".)

## Limits

What a receipt does not show, each pinned by a test:

- It does not show the inputs were true, complete or the right ones; it cites hashes, not records
  (`crates/receipt/README.md`, "What it does not do").
- It does not show the result follows from the inputs, or when it was made; `issued_at` is the signer's word
  (`docs/threat-model.md`, sections 1 and 2).
- It does not tell you whose key it is. There is no expiry and no revocation; getting the right public key is up to
  you (`docs/threat-model.md`, section 3).
- A receipt carries no audience and no nonce, so anyone holding it can show it again (`docs/threat-model.md`,
  section 2).
- Linux and macOS only: the crate uses Unix file permissions and does not build on Windows.

The receipt and log formats, and the full list of guarantees and their tests, are in `crates/receipt/README.md`. The
threat notes are in `docs/threat-model.md`.

## Use it with the rest

- **The `quarter` command:** `quarter receipts` hands off to this binary when the Quarter bundle is installed.
- **The Python verifier:** `verifiers/python/verify_receipt.py`, Python 3.9+ and the standard library only, a format
  check written from `crates/receipt/README.md`.
- A GitHub Action step that verifies a receipt chain in CI is on the roadmap (see "Not done yet").

## Verify a download

Each release ships `quarter-receipt` per platform in a `.tar.gz`, with `SHA256SUMS` and build attestations.

```sh
gh attestation verify quarter-receipt-<version>-<target>.tar.gz --repo quarterso/receipts
sha256sum -c SHA256SUMS
```

## Not done yet

- No crates.io or PyPI release yet; the tool ships as a GitHub release (archives, `SHA256SUMS`, attestations). The
  published crate names will be prefixed (`quarter-receipt`), since `receipt` and `schema` are taken.
- Exit codes do not yet follow the family convention (0 all clear, 1 needs a look, 2 refused or misused): a refused
  or malformed input exits 1, not 2, and a clap usage error exits 2 from the parser.
- No `--json` flag distinct from the default output: `verify` already prints JSON, but `keygen` and `issue` do not
  have a machine-readable mode yet.
- No GitHub Action to verify a receipt chain in CI yet.
- The Python verifier is carried over from the monorepo unchanged; it is format-checked (`ruff format`) but not yet
  linted with `ruff check`, which flags style-only findings on this reference implementation.
- No independent security review has been done.

This is one of the Quarter open financial tools. The family page: https://github.com/quarterso/quarter
