---
name: Bug report
about: A receipt signs, logs or verifies wrong
labels: bug
---

**What you ran.** The exact command, and the commit or version (`quarter-receipt --version`).

**What happened, and what you expected.** Paste the output. For a verify problem, say whether a key was pinned.

**A receipt that shows it.** Synthetic only: never attach a receipt that cites a real account number or customer
name. The test vectors in `crates/receipt/vectors` are a good base. If you cannot share one, describe the receipt
(which fields, whether it carries a log proof) instead.

**Your system.** OS, `python3 --version` for the Python verifier, and the Rust toolchain for the crate.
