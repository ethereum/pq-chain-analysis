---
id: ecrecover-caller-census
title: "Which callers of ecrecover does the registry not name yet, and which of them does the amended EIP-8151 leave exposed"
authors: [CPerezz]
status: published
started: 2026-12-19
published: 2026-12-19
topic: eip-8151
code:
  - https://gist.github.com/CPerezz/0329d1be3d6932ff9b9d356e764fc44d/438768d5596ddf9660b16b516a6edcb7c0334707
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
  and 5,700 more for the code cards run. The tail (step 7) was placed against the registry at `2b117e786` and checked
  again at `54abc9a81` (2026-12-20) before filing.
- **The EIP-8151 study's tables** at block 26,438,999: the codes its static scan flagged as calling `0x01`, their
  families (one per code skeleton and call signature), the addresses running each (own code, proxy slot, EIP-7702
  delegate, constant delegate), and the study's own placement of each family.
- **An archive node** (reth) for code, balances and call traces of sample transactions, at the latest block
  (2026-12-19).
- **Readers:** Claude Sonnet 5.5 agents, a few items each, with the brief in the code link. For the tail (step 7), one
  Claude Sonnet 5.5 call per item, and agents for what that call left open.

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
7. **The tail** (`tail_prep.py`, `tail_trace.py`, `resolve_impl.py`, `extract.py`, `oneshot.py`, `SYSTEM.md`,
   `BRIEF_TAIL.md`, `tail_file.py`): every family and unflagged group below the thresholds that step 5 did not read,
   with one traced sample transaction each. Where the verified source (Sourcify) of the code that ran the traced
   recovery, of the address in use or of its implementation shows a recovery, one model call reads a cut of it (the
   recovering functions, what they read, the functions that write it, any ERC-1271 branch) with the trace, and decides
   as in step 5. Agents (`BRIEF_TAIL.md`) read again what that call filed under an issue the amended text never covers,
   what it could not decide even with most of the verified files, what it took for a possible live fault, EIP-7702
   delegates without source whose traced recovery returned the account itself, and proxies whose implementation
   changed since their traced recovery (`handler_now.py`). Before the run, the call was compared with step 5 on 210
   items step 5 had read: 145 of the 155 it filed were filed there too, and it left 23 more open; where both filed, it
   chose the same root issue for 110 of 145 and the same coverage for 120. Filing is as in step 6.
8. **Second readings** (`hidden_q.py`, `hidden_h.py`, `fam_removed.py`, `fam_refs.py`, `fam_pick_members.py`,
   `member_states.py`, `HIDDEN.md`, `reconcile_hidden.py`, `second_file.py`): agents (`BRIEF_TAIL.md`) read again each
   decision that kept an item out of the queue and that no second reader had seen: the tail's one-call answers "not
   affected" whose cut shows no ERC-1271 branch (57), its "unsure" answers (7) and set-asides (6); named addresses whose
   reading found a pattern their entries lack (21); items without verified source whose traced recovery ran in ERC-4337
   validation for a signer other than the sender (75); a recovery given a fixed 3,000 gas (1); the first pass's
   set-asides and open questions (18); and families the EIP-8151 study read as not affected that hold 0.5 ETH or more
   (17). They also read the code families that only removed queue rows name: a reader who removes a row at an
   implementation, or at one clone in an end state, leaves every other address that runs the code without a row. Of the
   286 such families (70,036 callers), the removal rests on the code for 101 (judged on each removal's full text), on
   that one address's state for 107, and on the address not being in use for 78. Agents read the 185 families of the
   last two kinds at their richest and most recent members; where a family is large, the state its removal names was
   read at every member (`member_states.py`). Here an item counts as named only when the registry names its own address
   under the same pattern, or names the code that ran its recovery through a card or a list of copies under that
   pattern: a row at an implementation or a library names no address in use, and a row readers removed or moved names
   nothing.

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

**The tail** (`results/tail.csv`, without the items set aside privately): 6,030 items below the thresholds (4,968
families and 1,062 unflagged groups). 2,395 were read: 2,325 through verified source that shows a recovery, and 70
EIP-7702 delegates through their bytecode; the other 3,635 have no verified source that shows one, and are counted,
not read. 2,096 were to be filed, 232 are not affected, 28 are left with their question and 15 were set aside (11
scam kits); agents read 359 of them. Of the 2,096, 136 run code the registry already names or are named themselves
(41 are HeyMint collections whose presale check runs in an extension that has a row) and 4 named the address of
another item: 1,956 rows (`results/filed.csv`, `how` one-shot or second reading):

| Rows | Count | ETH held (block 26,670,971) |
|---|---|---|
| One call, covered as read | 1,026 | 1.5 |
| One call, not covered as read | 744 | 1.6 |
| Agents, covered as read | 98 | 2.0 |
| Agents, not covered as read | 88 | 0.1 |

Of the 832 not covered, 35 are `signature-rechecked` and 16 `7702-own-key-only`, all read by agents. 750 say
`unfixed: third-party` as read: mostly services whose users submit an operator's voucher with a key nothing replaces
(417 `fixed-signer`), and signed orders or registrations that someone else submits (231
`entry-by-own-signature-only`). The most frequent reason for "not affected" in the tail is signer code asked through
ERC-1271 when the recovery fails (130 of 232); then a path closed for good or gating nothing of value, and code that no
longer recovers (a proxy upgraded since, or an EIP-7702 account whose recoveries ran under an earlier delegate).

**Cards whose recovery runs in validation.** 132 cards of covered patterns without `unfixed` recovered, at their own
address, inside `validateUserOp` or `validatePaymasterUserOp` in the window (traced; `epcheck.py`, `epverify.py`):
61 in `fixed/` (47 PQ-17, 14 PQ-19) and 71 in `findings/`. Under "Severity" such a check is `no-vouch` unless the key
has a direct setter; they were handed to the lead to read again.

**Second readings** (`results/second.csv`, which supersedes `results/tail.csv` for the items it lists; without the
items set aside: scam and drainer kits, and those set aside privately): 387 items read again. 232 were to be filed,
138 are not affected, 5 are left with their question and 12 were set aside. Of the 232, 226 became rows; 2 are
PQ-35 (a secret revealed on chain checked through `ecrecover`), which has no root issue in the queue, and went to the
lead; 4 were named or filed already. 121 of the rows are addresses in use of families that only removed rows named:
proxies and clones whose implementation or sibling was removed, among them a stablecoin's permit at its proxy,
multisig ISMs of a cross-chain messaging protocol whose validator sets are fixed in their clone's code, Safe
multisigs, and mint, claim and escrow clones whose removed sibling had ended. The stricter rule for "named" also files
86 items of the tail that the first filing had taken as named through a row at the code they run. In all, 312 rows
(`results/filed.csv`, `how` second reading, or the item's earlier reading):

| Rows | Count | ETH held (block 26,673,143) |
|---|---|---|
| Second reading, not covered as read | 120 | 26.5 |
| Second reading, covered as read | 106 | 15,138.2 |
| Earlier reading, now filed (2 not covered) | 86 | 0.25 |

EtherDelta's exchange holds 15,127 ETH of the covered rows: its makers' signed orders are a shortcut they keep by
placing orders on chain. Where a family is large, the state read at every member settled it: of 4,305 Keep ECDSA keeps
none but an uninitialized master is active; of 4,306 tBTC v1 deposits none awaits a signature; every launchpad clone
(103) has ended or has no signer and every yield token (52) has expired; of the Robonomics liabilities 1,210 are not
finalized (one per family is filed); of 21 key-registration contracts 8 are still open but gate nothing of value.

The 101 families whose removal rests on the code were not read again: if the reason is right, it holds for every
address that runs the code. `results/removed_families.csv` lists 98 of them for a discover task: up to ten callers of
each that run code now and that no entry names (the five holding the most ETH and the five most recent), with the
family's removed rows. `removal_basis` is how a model call read each removal's full text: `code` (the code alone),
`state` or `mixed` (one address's state is part of the reason), `none` (none of these recognised: removals that give
no reason, or speak of an address that does not itself recover, and some code reasons); `priority` puts `none` first,
then `state`, `mixed` and `code`, then the ETH of the live callers.

**Unread items in use** (`results/unread.csv`, without the items set aside privately): of the tail's 3,559 items
without verified source that shows a recovery, 904 hold ETH at block 26,438,999 or recovered after block 25,790,999
(90 days before it).
The file lists 895 of them for discover tasks: the representative address, its callers and recoveries, its last
recovery block, its ETH, and the traced sample transaction with its selector. `shape` is what that transaction's
recovery shows: `other-key-4337` (a key other than the sender's, inside ERC-4337 validation), `other-key`, `sender`
(the sender's own key), `no-recovery` (no recovery, or no trace) or `self` (the contract's own address). The file is
sorted by shape in that order, then by ETH.

## Limits

- Calls before block 2,400,000 are not in either source; there, only the study's static scan of live code reaches.
- The corpus holds successful calls only; a contract whose every call failed is missing.
- Callers are placed by the study's family of the code they ran at block 26,438,999, or for later callers by the code
  read on 2026-12-19. An account that changed its EIP-7702 delegate since its recoveries is read by its current code.
- A family is read through one or two sample transactions and one representative address; other members may differ
  in state (who holds a key, what is at stake). Families that only removed rows name (step 8) are read at their
  richest and most recent members, and at every member only for the one state value their removal names.
- The reading is minimal by design: it chooses a root issue and says whether the amended text covers it; the queue's
  readers check every claim before a card is written.
- Below the routing thresholds, items are read by one model call, and by agents only where that call leaves a doubt
  (step 7); of those items, 3,559 with no verified source that shows a recovery are counted, not read (76 were read in
  step 8). In their traced call, 2,604 recover a key other than the sender's (20 of them in ERC-4337 validation), 687
  the sender's, one the contract's own address, and 267 show no recovery or have no trace. Together they hold 5.4 ETH;
  904 hold ETH or recovered after block 25,790,999, 90 days before block 26,438,999 (`results/unread.csv`).
- Five items of step 8 are left with their question (`results/second.csv`). The families whose removal rests on the
  code are listed, not read (`results/removed_families.csv`).
- Value is ETH at block 26,438,999 for families, and ETH on 2026-12-19 for the addresses read; tokens are not counted.
