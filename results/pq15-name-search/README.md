# PQ-15 verified-source name search (#3512)

A full pass over Sourcify's verified mainnet sources for functions named claim, redeem, settle,
challenge, slash, dispute, cashout or withdraw-with-signature in files that recover a signature,
then one read per distinct (function, file) template.
Companion to #3460 (bytecode half) and #3424 (known protocols by address).

## Method (re-run it this way)

`search.py` is the script: `uv run results/pq15-name-search/search.py` reads the export, runs the
join and filters below, writes `hits.tsv` and prints the counts. It was fixture-tested on local
tables; the author has not run it against the full 60 GB export.

**A run today gives more rows than `hits.tsv` holds.** The list comes from the search's
first run, on the 2026-12-08 export, which is gone. Two reviews compared it with the script's filters:

- casparschwa (#4130), on one slice of the 2026-10-22 export (570 addresses): every `hits.tsv` triple on those
  addresses came back (1,797 of 1,797), with 155 more triples on 24 addresses. The reviewer read all 24, and
  none is PQ-15.
- skylenet (#3527, 2026-12-24), on the full export of that day, with the filter `recover\s*\(` alone: 47,428 of
  the 47,746 rows came back, and 5,306 more. The 318 missing rows (133 addresses) are texts that only mention
  `ecrecover`, `tryRecover` or `ECDSA.recover`, with no `(` after it. Of the 5,306, 4,256 are older texts that
  call `recover(` and name none of the three, 591 are older texts that do name one, and 459 were verified after
  2026-12-08.

So `recover\s*\(` is not wider than the three names, as this file used to say: each finds texts the other
misses. The script now takes both. `hits.tsv` holds both kinds too (of 26 of its files read again on 2026-12-24,
19 match either filter, 6 only `recover(`, 1 only a name), so neither filter alone made it, and the first run's
exact filter is not recorded. With both, every row the second review missed is kept by the filter, and a run
gives more rows than the list. The script has not been run on the full export since that change.

The script as first committed also wrote addresses as Python byte reprs, deduped only within each 10,000-row
batch (the cause of the 295 duplicates below) and counted dropped (row, function) pairs. It now writes `0x`
lowercase hex, dedupes across the whole run and counts dropped address-file rows.

1. Source: the Sourcify full-text parquet export of 2026-12-08
   (https://docs.sourcify.dev/docs/repository/download-dataset, `s3://sourcify-production-parquet-export/v2/`) —
   33,191,602 address-file rows from 1,181,312 source texts. The join is chain 1:
   `contract_deployments` → `verified_contracts` (deployment) → `compiled_contracts_sources`
   (compilation) → `sources` (content), one row per (address, file).
2. Keep the texts that recover a signature. The script takes a text that names `ecrecover`, `ECDSA.recover` or
   `tryRecover`, or that contains `recover\s*\(`, all case-insensitive. The first run kept 33,198 texts; the
   counts from here on are that run's.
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

One line per template read is on #3512. The one shape that passed PQ-15 is a 2018 plasma root
chain whose exits re-check the payer's signature. It is the confirmed card
`findings/rootchain-18c3a22f-signature-rechecked.md` (#4013, confirmed in #4014), so this search
files no card of its own. #3512 found it first (2026-12-18, block 26,650,000). Everything else
read was a same-call voucher (checked and spent in one call), an own-funds claim without a
signature, a two-step ownership transfer, or ERC-4626 redemptions — not this pattern.

Coverage was not complete: templates of 1–7 addresses were sampled, and several templates of
8–39 addresses never got a read — SignatureMerkleDrop128.claim (39 addresses), QuestFactory's
claim-signer setter (31), StaticATokenLM.claimRewards (30 at its largest path, several path
variants), RandomSignatureMint._collectAmountOnClaim (30), KeyProof._challenge (10), BatPay's challenge functions (9), AaveProtoGovernance.challengeVoters
(9), ChallengeDetail.closeChallenge (8) — all named as unread on #3512 for a second pass.
skylenet's #3527 review sampled several of them: not PQ-15.

## Leads for the second pass

casparschwa's review on #3527 (#4130) found two families with the PQ-15 shape among the hits
that "everything else" above covered. Neither has a card or a read line on #3512 yet.

- **Nahmii settlement and fraud challenges (12 addresses).** `challenge` in
  FraudChallengeBySuccessivePayments needs both payments to pass `onlySealedPayment`, which recovers
  the wallet's own signature (`isGenuineWalletSignature`). A double-spender whose account takes real
  code would make its own payments unchallengeable. Read the family as one: the client fund it
  protects was not read.
  - FraudChallengeBySuccessivePayments 0xc4f14c4cd7ce3d03374a8c7b0fe8a8ce79bfdb22
  - FraudChallengeByPayment 0x4ae18c683d240b2ed73353f5e68c885ae4585f3a
  - DriipSettlementByPayment 0xada857dd54ca3f94330b3fc86187f79d9dd9e9ca, 0xd2600fd59786b44c4869066018870aa33417f8f2
  - DriipSettlementChallengeByPayment 0x50daabcf9d349a8b7b1b343546fd9fd171c1e532, 0x906fd331f5e382f05b8ae26900140c37f0db139a
  - DriipSettlementDisputeByPayment 0x874a9ed53ab67130ddd03398d8a5f48b4727354a, 0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153
  - NullSettlementChallengeByPayment 0x34fe0c8100dc8ec65e50ff195faa93297ebf4f19, 0xa377a523e10fc5331948de3944786500394901e3
  - NullSettlementDisputeByPayment 0xe48df3d328b836f835c1d649c64499b1ce862107, 0xee322a2e5e54e92b19125dfa8c52c9ab31c9cffe
- **EscrowFactory `cashout` (19 addresses).** `cashout` needs the escrower trade key's signature
  over the traded amount. Without it, the escrower takes the escrow back by `refund` or
  `forceRefund` after the timelock. Read it against the confirmed CRITICAL cards
  `escrowlibrary-f51e2a77` and `escrowlibrary-301fc356`, which have the same shape. The factories
  hold no ETH; the escrows hold the funds. 0xf0fe1fadb8f780586e52d950c6066ed4e329a640 matched on
  `resolveDispute`. The review names it an open review row under another pattern, but main has no
  row, card or triage entry for it today, so run `tools/find.py` on it before reading.
  - 0x07dce5d0d136617094fbfe0e5dfe157bd21a0433, 0x1033308a143860c33456bb966c4bdb3b76c980c6,
    0x30e4b269a719dc1dde91547d578b0e76fd2fe59f, 0x3dba270613a7ba0fdc7075a795c85dd05ba97301,
    0x3f82b40dd47ced284dc37aaa9a89e2510916bfd4, 0x4620dd910125f4caa9ea9bc4b77abc8f0c766eb6,
    0x61bef424aec83c609343bae309ed10409d1640d0, 0x6e4c954cc7a34adb876c9a4dd7b0387015e857a3,
    0x8e382cb7f04b4d9b6d4cc87ebd9ec425b03a0311, 0x8f893f582052f579b4d314a1b6594a6a531776d6,
    0x95d4968a2a395faf8c8d92e026eaae73e759ce3a, 0x984feab0d0537cebea32382fc34ddf2ad6739180,
    0xa1e2e47ff8bc67e60ee9f016404360ba41a677c5, 0xad480126004af8cda3c7be6067f916b362936a44,
    0xc70959547db96694911445a3c0070eae2b2c38d7, 0xd30117c4e3a21c29309679c8441364cacd118e8d,
    0xdaae1896e74e9a46f952292fef8bfc9d53b98251, 0xeb6e7529312dc1ed78424484b45efb71b8efb749,
    0xf0fe1fadb8f780586e52d950c6066ed4e329a640
