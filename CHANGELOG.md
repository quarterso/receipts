# Changelog

Changes to the crates in this repository are listed here. Versions follow semantic versioning. While the version is below 1.0.0, a minor version may change the public API. The receipt format carries its own version in its signing prefix, `open-finance-receipt/1`. A change to the signed bytes will change that number.

## Unreleased

- Cargo.lock: serde, serde_core and serde_derive move from 1.0.229, which was yanked, to 1.0.230. No code
  change; cargo-deny refused the yanked versions.

- **serde_json 1.0.157, for RUSTSEC-2026-0649.** Deserializing a `RawValue` from a `Map` skipped JSON validation. Quarter Receipts never builds a `RawValue`, so no output changes; the dependency check fails on the advisory, so the lock moves.

## 0.3.2 (2026-12-04)

The first release from this repository.

- **Its own repository.** Quarter Receipts was split out of the `quarter` monorepo with its history: the `receipt` crate and the `quarter-receipt` command, the Python verifier and the receipt vectors.
- **One schema, from Quarter Ingest.** The `receipt` crate now depends on the `schema` crate in quarterso/ingest, pinned to tag v0.3.2, instead of keeping its own copy, so the record shape a receipt cites cannot drift from what Ingest writes.
- **The Python verifier keeps working on Python 3.9**, as its README promises; CI now tests it on 3.9 and 3.13.

## Before the split

The `receipt` and `schema` crates, the Python verifier and the receipt vectors were developed in the `quarter` monorepo. For every change up to the split, see its changelog: https://github.com/quarterso/quarter/blob/main/CHANGELOG.md
