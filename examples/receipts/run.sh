#!/bin/sh
# Quarter Receipts: verify a signed receipt offline, with the Rust CLI and the Python verifier, against the committed
# test vectors. It then shows that a tampered receipt and a wrong result are refused. Run from the repository root
# after `cargo build --locked`.
set -eu
bin=${QUARTER_RECEIPT_BIN:-target/debug/quarter-receipt}
v=crates/receipt/vectors
key=f04c348fd915e55b39a71fa1aad781b13a2df1e6fbf8a1a348239774b0c574b7
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT

# A good receipt verifies, with both verifiers.
"$bin" verify "$v/receipts/1.json" --key "$key" --result "$v/result.json" --log "$v/log" > "$out/rust.json"
grep -q '"valid": *true' "$out/rust.json"
python3 -I verifiers/python/verify_receipt.py --key "$key" --result "$v/result.json" --log "$v/log" \
  "$v/receipts/1.json" > "$out/python.json"
grep -q '"valid": *true' "$out/python.json"

# A tampered receipt is refused: flip one hex digit of the signature.
python3 -I - "$v/receipts/1.json" "$out/tampered.json" <<'PY'
import json, sys
r = json.loads(open(sys.argv[1], encoding="utf-8").read())
sig = r["signature"]
r["signature"] = ("1" if sig[0] == "0" else "0") + sig[1:]
open(sys.argv[2], "w", encoding="utf-8").write(json.dumps(r))
PY
if "$bin" verify "$out/tampered.json" --key "$key" --result "$v/result.json" > "$out/tampered-out.json" 2>&1; then
  echo "a tampered receipt verified" >&2
  exit 1
fi

# The same receipt checked against a different result must fail: its result hash no longer matches.
printf '{"payouts": 0}\n' > "$out/other-result.json"
if "$bin" verify "$v/receipts/1.json" --key "$key" --result "$out/other-result.json" > "$out/wrong.json" 2>&1; then
  echo "a receipt verified against the wrong result" >&2
  exit 1
fi

echo "receipts: ok (both verifiers accept the vector; a tampered receipt and a wrong result are refused)"
