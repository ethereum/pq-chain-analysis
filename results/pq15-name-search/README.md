# PQ-15 verified-source name search (#3512)

A full pass over Sourcify's verified mainnet sources for functions named claim, redeem, settle,
challenge, slash, dispute, cashout or withdraw-with-signature in files that recover a signature
(`ecrecover`, `ECDSA.recover`, `tryRecover`), then one read per distinct (function, file) template.
Companion to #3460 (bytecode half) and #3424 (known protocols by address).

## Method (re-run it this way)

1. Source: the Sourcify mainnet (chain 1) full-text export of 2026-12-08 — 33,191,602 address-file
   rows from 1,181,312 source texts.
2. Keep the 33,198 texts that contain `ecrecover`, `ECDSA.recover` or `tryRecover`.
3. In those, take every function definition whose name matches, case-insensitive: `claim`,
   `redeem`, `settle`, `challenge`, `slash`, `dispute`, `cashout`, or `withdraw` with a
   signature/voucher term. This gives 15,833 address-file rows. Rows under `node_modules/`,
   `test/`, `mock`, `lib/`, `deps/`, `forge-std` and `@openzeppelin` paths are dropped (570),
   leaving 15,185 rows over 14,567 addresses.
4. Rows per term: claim 25,156, redeem 10,791, dispute 5,091, settle 3,162, slash 2,561,
   challenge 997, withdraw+sig 404, cashout 113.
5. Before reading, dedupe against everything already known: every address of a
   `triage/`, `findings/` or `fixed/` card with `pattern: PQ-15` (102) and every settled
   `signature-rechecked|` row of `review/queue.tsv` (36) — 30 hit addresses were already known,
   14,537 are new. Check `tools/find.py` per candidate and grep `review/` for rows (one hit,
   the Polygon StakeManager implementation 0x51aba8b2, is a settled row and was left there).

`hits.tsv` is the kept list: address, file path, function name. One hit per (address, path,
function) triple.

## Read results

The read pass covered every template of 15 addresses or more, plus the distinctive smaller
templates (all cashout names, the withdraw+sig names, top slash/challenge/dispute/settle names).
One line per template read is on #3512. The one shape that passed PQ-15 is filed:
`triage/rootchain-18c3a22f-signature-rechecked.md` (a 2018 plasma root chain whose exits
re-check the payer's signature). Everything else was a same-call voucher (checked and spent in
one call), an own-funds claim without a signature, a two-step ownership transfer, or ERC-4626
redemptions — not this pattern.
