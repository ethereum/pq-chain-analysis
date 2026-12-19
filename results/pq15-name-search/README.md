# PQ-15 verified-source name search (#3512)

A full pass over Sourcify's verified mainnet sources for functions named claim, redeem, settle,
challenge, slash, dispute, cashout or withdraw-with-signature in files that recover a signature,
then one read per distinct (function, file) template.
Companion to #3460 (bytecode half) and #3424 (known protocols by address).

## Method (re-run it this way)

`search.py` is the script: `uv run results/pq15-name-search/search.py` reads the export, runs the
join and filters below, writes `hits.tsv` and prints the counts. It was fixture-tested on an
in-memory table, not re-run against the full 60 GB export.

1. Source: the Sourcify full-text parquet export of 2026-12-08
   (https://docs.sourcify.dev/docs/repository/download-dataset, `s3://sourcify-production-parquet-export/v2/`) —
   33,191,602 address-file rows from 1,181,312 source texts. The join is chain 1:
   `contract_deployments` → `verified_contracts` (deployment) → `compiled_contracts_sources`
   (compilation) → `sources` (content), one row per (address, file).
2. Keep the 33,198 texts whose content matches `recover\s*\(` case-insensitively. That is wider
   than the ecrecover / ECDSA.recover / tryRecover names: a text whose own lines only call
   `.recover(` (an imported OpenZeppelin bundle) is kept too, as with TantinBridge.sol
   0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925, which has no recover call of its own beyond
   `.recover(`.
3. In those, take every function definition whose name matches, case-insensitive: `claim`,
   `redeem`, `dispute`, `settle`, `slash`, `challenge`, `cashout`, or `withdraw` followed by
   `sig`, `voucher` or `receipt` (`withdraw.*(sig|voucher|receipt)` — the receipt branch is real:
   11 triples have receipt but no sig or voucher). This gives 15,833 address-file rows. Rows under
   `node_modules/`, `test/`, `mock`, `lib/`, `deps/`, `forge-std` and `@openzeppelin` paths
   (case-insensitive substrings; `lib/` does not cover `libs/`) are dropped (570), leaving 15,185
   rows over 14,567 addresses. 15,833 − 570 is 15,263, not 15,185: 78 address-file pairs the
   recorded intermediates do not account for. The gap is not reconstructable; `hits.tsv` is the
   artifact of record.
4. One row per (address, path, function) triple, deduped. As first written, `hits.tsv` held
   48,041 rows with 295 duplicate triples; deduped it holds 47,746 triples over 15,185
   address-file pairs and 14,567 addresses. A triple can match two terms (222 do), so the
   per-term counts below sum to 47,968, not 47,746.
5. Rows per term, unique triples: claim 25,034, redeem 10,759, dispute 5,084, settle 3,079,
   slash 2,538, challenge 962, withdraw+sig 400, cashout 112.
6. Before reading, dedupe against everything already known: every address of a
   `triage/`, `findings/` or `fixed/` card with `pattern: PQ-15` (102) and every settled
   `signature-rechecked|` row of `review/queue.tsv` (36) — 30 hit addresses were already known,
   14,537 are new. Check `tools/find.py` per candidate and grep `review/` for rows (one hit,
   the Polygon StakeManager implementation 0x51aba8b2, is a settled row and was left there).

`hits.tsv` is the kept list: address, file path, function name, one row per triple.

The 2026-12-08 export cannot be re-created: it grows daily, and the 2026-12-19 export held
33,781,667 address-file rows from 1,187,817 source texts. Counts past the snapshot's date drift
with it.

## Read results

One line per template read is on #3512. The one shape that passed PQ-15 is filed:
`triage/rootchain-18c3a22f-signature-rechecked.md` (a 2018 plasma root chain whose exits
re-check the payer's signature; re-rated CRITICAL funds-loss on #3527's review). Everything else
read was a same-call voucher (checked and spent in one call), an own-funds claim without a
signature, a two-step ownership transfer, or ERC-4626 redemptions — not this pattern.

Coverage was not complete: templates of 1–7 addresses were sampled, and several templates of
8–39 addresses never got a read — SignatureMerkleDrop128.claim (39 addresses), QuestFactory's
claim-signer setter (31), StaticATokenLM.claimRewards (30 at its largest path, several path
variants), RandomSignatureMint._collectAmountOnClaim (30), EscrowFactory.cashout (18),
KeyProof._challenge (10), BatPay's challenge functions (9), AaveProtoGovernance.challengeVoters
(9), ChallengeDetail.closeChallenge (8) — all named as unread on #3512 for a second pass.
skylenet's #3527 review sampled several of them: not PQ-15.
