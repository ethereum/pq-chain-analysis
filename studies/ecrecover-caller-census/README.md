---
id: ecrecover-caller-census
title: "Which callers of ecrecover does the registry not name yet, and which of them does the amended EIP-8151 leave exposed"
authors: [CPerezz]
status: published
started: 2026-12-19
published: 2026-12-19
topic: eip-8151
code:
  - https://gist.github.com/CPerezz/0329d1be3d6932ff9b9d356e764fc44d/c642e5170237d37117fb4092362531ab706a984f
spec:
  repo: ethereum/EIPs
  path: EIPS/eip-8151.md
  commit: "aa898f9d7fb96663cb153d90f97319749a0bffa0"
---

## Goal

Every contract or account that ran `ecrecover` (precompile `0x01`) on mainnet, set against what the registry already
names: a card, a queue row, a listed copy, or the code a card's address runs. Nothing that called it should be left
out by accident. For what no entry names, the least reading that decides whether it is a finding under the amended
EIP-8151, and under which issue. The rows it files go to the review queue, where readers write the cards.

## Setup

- **Calls up to block 24,699,999:** the EIP-8151 study's copy of the precompile-usage corpus (precompile-tracer, blocks
  2,400,000 to 24,699,999; successful calls only), with each call's recovered address computed: 331.9M calls by
  1,463,133 callers.
- **Calls from block 24,500,000 to 26,665,322:** Xatu's `canonical_execution_transaction_structlog_agg` (ClickHouse,
  read through `panda`), which keeps one row per call frame, precompile frames included. Xatu's
  `canonical_execution_traces` leaves precompile calls out (one row to `0x01` in 10,000 blocks, a value transfer). A
  caller is the call's execution context: the nearest ancestor frame that is not a `DELEGATECALL` or `CALLCODE`. In
  every 100,000 blocks, 99,954 to 99,991 have frames.
- **The registry** at `08ddac0e8` for the placement, and at `d8b2813b` (2026-12-19, 19:02 UTC) before filing: cards
  in `findings/`, `triage/` and `fixed/` (their address, their implementation, the code their explorer link names, an
  EIP-7702 delegation target in a check), queue rows, lists of copies, the not-reviewed list: about 186,000 addresses,
  and 5,700 more for the code cards run.
- **The EIP-8151 study's tables** at block 26,438,999: the codes its static scan flagged as calling `0x01`, their
  families (one per code skeleton and call signature), the addresses running each (own code, proxy slot, EIP-7702
  delegate, constant delegate), and the study's own placement of each family.
- **An archive node** (reth) for code, balances and call traces of sample transactions, at the latest block
  (2026-12-19).
- **Readers:** Claude Sonnet 5.5 agents, a few items each, with the brief in the code link.

## Procedure

1. **Callers in the window** (`ctx.sql`, `run_ctx.py`): one query per 5,000 blocks, each call to `0x01` with its
   context, the code address that ran it and whether an ERC-4337 EntryPoint was on the path; merged with the
   corpus's callers.
2. **Placement** (`known2.py`, `combine.py`): a caller is named when its own address is; else when its code family
   has an address the registry names; else it is unflagged (the static scan flagged no code it runs) or on an
   unnamed flagged family.
3. **Unflagged callers of the window** (`phase2.py`, `phase3.py`): grouped by the code that ran the recovery (an
   EIP-7702 delegate, an implementation, or their own code, read on the node), and placed by that code.
4. **Routing of unnamed families** (`route.py`) by the study's own placement of each, its value and its use: read
   and not affected by the study (signer code asked first, or by design), none; the study's scam kits, counted; a
   shape the amended text covers (a key a function replaces; a signed shortcut beside a direct call), a row without
   a reading; anything else, read when it holds 0.1 ETH or more or made 100 or more recoveries with the last after
   block 24,000,000, and listed otherwise. Unflagged groups are read when they had 50 or more recoveries in the
   window, five or more callers, or a recovery on an EntryPoint path.
5. **Reading** (`dossier.py`, `augment.py`, `BRIEF.md`): one dossier per item (balances, call traces of one or two
   sample transactions, verified source around each recovery, heimdall output for code without source). A reader
   decides only what filing needs: the pattern, whether the amended text covers it and why, and the address in use
   that holds the most.
6. **Filing** (`rows_from_reviews.py`, `covered_rows.py`): one queue row per family under its root issue, written as
   `review.rows add` writes it, with `study` and the first source set to this study; its note gives the reason. An
   address the registry already names gets no row. A pattern with no root issue would go to `triage/` (none did).

## Reproduce

Not fully possible yet: steps 2 to 4 read the EIP-8151 study's tables, which are not published. Step 1 needs `panda`
with access to Xatu; steps 3, 5 and 6 need an archive node.

## Results

Every caller of `ecrecover` in the two sources, set against the registry at `08ddac0e8`:

| What names them | Callers | Recoveries |
|---|---|---|
| Their address is named (a card, its implementation, a row, a copy, the not-reviewed list) | 70,220 | 268.3M |
| Their code family has a named address | 3,323,976 | 116.2M |
| On a flagged family that no entry names (6,925 families) | 60,280 | 43.0M |
| On code the static scan did not flag | 454,790 | 6.0M |

Most callers the static scan did not flag are new: 395,276 recovered only after block 24,500,000. Grouped by the code
that ran their recoveries, 368,696 run an EIP-7702 delegate or an implementation a card already names, and 9,216 a
named family. The other 15,150, with the 6,925 unnamed families, were routed (`results/routed.csv`): 655 families the
study read as not affected, 693 scam kits (counted, not listed), 229 in a covered shape, 4 in an uncovered shape, 357
with value or recent use, and 4,987 below that, listed and not read.

**Read:** 860 items, each a family or a group of callers on one code (`results/reviewed.csv`, without the scam kits and
the items set aside for other reasons). 554 were to be filed, 264 are not affected, 3 are left with their question,
and 33 were set aside (18 scam kits). A second pass read again, with their questions, the 20 items a first reader
could not decide, and 19 families below the thresholds whose verified source (201 of the 2,069 are on Sourcify) names
a channel, voucher, ticket, challenge or settlement near a recovery (`srcscan.py`). The most frequent reason for "not affected": an EIP-7702 account that has since
delegated to code with no recovery (a sweeper, a batch executor), while its recoveries ran under a delegate a card
already names; then signer code asked first (ERC-1271).

**Filed:** 763 rows in the review queue, named for this study (`results/filed.csv`):

| Rows | Count | ETH held (block 26,666,599) |
|---|---|---|
| Read, and not covered by the amended text as read | 211 | 437.6 |
| Read, and covered as read | 323 | 56.0 |
| Placed in a covered shape by the EIP-8151 study's own reading, not read again | 229 | 35.0 |

Of the 211, 30 are `7702-own-key-only` (accounts whose delegate accepts only the account's own key) and 12
`signature-rechecked` (a DKG result checked against each member's key, an escrow voucher, payment and casino
channels, a node registry's conviction, a certificate notary). Most others are services whose users submit an operator's signature
(`unfixed: third-party` as read). One exchange holds 405.8 ETH of the 437.6: Switcheo's BrokerV2, whose operator
submits users' signed withdrawals; users keep a delayed direct withdrawal. A reading is a first reading: the queue's
readers check every claim before a card is written.

**Cards whose recovery runs in validation.** 132 cards of covered patterns without `unfixed` recovered, at their own
address, inside `validateUserOp` or `validatePaymasterUserOp` in the window (traced; `epcheck.py`, `epverify.py`):
61 in `fixed/` (47 PQ-17, 14 PQ-19) and 71 in `findings/`. Under "Severity" such a check is `no-vouch` unless the key
has a direct setter; they were handed to the lead to read again.

## Limits

- Calls before block 2,400,000 are not in either source; there, only the study's static scan of live code reaches.
- The corpus holds successful calls only; a contract whose every call failed is missing.
- Callers are placed by the study's family of the code they ran at block 26,438,999, or for later callers by the code
  read on 2026-12-19. An account that changed its EIP-7702 delegate since its recoveries is read by its current code.
- A family is read through one or two sample transactions and one representative address; other members may differ
  in state (who holds a key, what is at stake).
- The reading is minimal by design: it chooses a root issue and says whether the amended text covers it; the queue's
  readers check every claim before a card is written.
- Below the routing thresholds, 2,069 families with verified source and 2,918 without are counted, not read.
- Value is ETH at block 26,438,999 for families, and ETH on 2026-12-19 for the addresses read; tokens are not counted.
