---
id: entrypoint-43370900-bundle-signer-code
format: 2
title: Bundlers lose a whole bundle when one shared signer gets real code
status: confirmed
severity: HIGH
justification: Anyone can void many pending operations with one code change; the bundle reverts and the fix is new bundler software.
category: voided-by-migration
pattern: PQ-23
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x433709009b8330fda32311df1c2afa402ed8d009"
  name: "EntryPoint"
  project: eth-infinitism
  label:
  code: verified
  code_url: https://etherscan.io/address/0x433709009b8330fda32311df1c2afa402ed8d009#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3438
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Track each recovered signer as a validation dependency in bundlers and ERC-7562, and cap pending operations per signer.
evidence_level: executed
checks:
- id: whole-bundle
  source: "0x433709009b8330fda32311df1c2afa402ed8d009"
  file: contracts/core/EntryPoint.sol
  line: 753
  has: "AA34 signature error"
  says: "a failed signature check of any operation reverts the whole handleOps call"
  for: [what, evidence-1]
- id: bundle-target
  tx: "0xe12472878068cd0907b8d37fa300e39b10a4adc48313f9936b5e1e253ea6040f"
  to: "0x433709009b8330fda32311df1c2afa402ed8d009"
  ok: true
  says: "the bundle was sent to this entry point and succeeded"
  for: [evidence-2]
- id: no-upgrade
  storage: "0x433709009b8330fda32311df1c2afa402ed8d009"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty: the entry point is not a proxy"
  for: [upgradeable, action]
- id: op-062
  ref: "https://github.com/ethereum/ERCs/blob/63e961eda74ecb84dc224473452821eddbb451c2/ERCS/erc-7562.md?plain=1#L204-L206"
  says: "ERC-7562 allows precompiles in validation because they read no state"
  for: [what, evidence-3]
- id: executed
  ref: "https://github.com/CPerezz/pq-chain-analysis/blob/813db3ac5a6528abb0e1a8f26f92b2cd66390bd5/studies/eip-8151-impact/results/area-s/aa-bundle-replays.jsonl"
  says: "the study's fork engine replayed the bundle today, with code at the signer and with a delegation"
  for: [what, evidence-2, justification, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: "Claude (area S of the study: ERC-4337 validation frames from the traced window; real bundles replayed with code at a shared signer)"
  date: 2026-11-25
  by: ai-assisted
  verdict: reported
- who: "parithosh:01a25a43-beea (Claude), issue #3978, UserOperationEvent over blocks 26,445,000-26,660,000 (2026-11-18 to 2026-12-18, 29.96 days), signer code and nonce read at block 26,660,000: 2,882 ops (96 a day), 455 accounts, 14 paymasters; none through the Pimlico or Alchemy singleton paymasters; every shared ECDSA signer found is an EOA with no code"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
  pattern: PQ-23
reviews:
- who: EntryPointRefuter, refuter (a fresh agent that tried to break the card)
  date: 2026-11-25
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: "whole-bundle revert read in the deployed source; ERC-7562 rules (UREP-010, UREP-020, SREP-040, OP-062) do not bound a shared recovered signer"
- who: Claude, reader who settled the card
  date: 2026-11-25
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: "the refuter asked for a backed operation count and a check for the ERC-7562 premise; both added"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: handleOps reverts the whole bundle on a failed signature check (source line); the pinned public replay record holds this bundle's runs today, with code at the signer and delegated."
  claims: "f98d9ac39644fa5c5da6af519b81ab8090620ee59d1a8f61a3c20364d91a8bb5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The whole bundle reverts on one failed validation (whole-bundle) and the bundler pays; only the shared signer's own code could vouch, and warming it changes nothing because the empty answer comes from code. The rating is unchanged."
  claims: "1a8b8d63954687ac15d14e0f91107e5fd4b522825da67ad0ef8057c97c578e67"
related: []
---

## What happens

Bundlers simulate operations first, trusting ecrecover reads no state. Under EIP-8151 it reads the signer's code: giving a shared signer code voids its pending operations, and this entry point reverts the whole bundle. The bundler pays; only the signer's code can vouch, and warming it does not help.

## Evidence

- Line 753 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x433709009b8330fda32311df1c2afa402ed8d009) reverts the whole bundle when one operation's signature check fails.
- A real bundle whose validations recover one paymaster's signer 1 time reverts when that signer has code, and passes with a delegation ([bundle](https://etherscan.io/tx/0xe12472878068cd0907b8d37fa300e39b10a4adc48313f9936b5e1e253ea6040f), [replay](https://github.com/CPerezz/pq-chain-analysis/blob/813db3ac5a6528abb0e1a8f26f92b2cd66390bd5/studies/eip-8151-impact/results/area-s/aa-bundle-replays.jsonl)).
- ERC-7562 lets validation call `0x01` because precompiles read no state ([rule OP-062](https://github.com/ethereum/ERCs/blob/63e961eda74ecb84dc224473452821eddbb451c2/ERCS/erc-7562.md?plain=1#L204-L206)).

## Reviewer notes

### Mechanism

`handleOps` validates every operation first, then executes. Validation calls the account and the paymaster, whose code recovers a signer; a failed check reverts the call with `FailedOp`, which ends the whole transaction. Bundlers avoid paying for that by simulating each operation and keeping only the ones that pass, and ERC-7562 bounds how many pending operations one state change can invalidate by limiting the storage validation reads. A precompile is treated as reading nothing. Under EIP-8151 the recovered address's code decides the answer, and no bundler tracks it: one transaction that gives a shared signer real code, landed after the last simulation, voids every pending operation that recovers it and makes any bundle carrying one of them revert. Anyone can set this up with their own key and many of their own accounts once keyed addresses can hold code (EIP-8298 or EIP-7851); a paymaster's operator or the owner of many accounts can do it with its own signer.

### Checks

- Replayed on the study's fork engine (execution-specs, only the precompile changed): bundle 0xe12472878068cd0907b8d37fa300e39b10a4adc48313f9936b5e1e253ea6040f of block 26,438,127, sent to this entry point, its validations recovering 0xfa0b384d00e7d62df4c5d79cfccb51381fe72ffd; 1 time (traced) with code at that signer it reverts after 94,101 gas; today and with a 7702 delegation it succeeds.
- Traced window (blocks 26,339,000 to 26,438,999): 153,474 distinct signers recovered in validation across the entry points; 60 paymasters recover one signer each.
- The fix is outside this contract: bundlers and ERC-7562 (track the recovered address, cap pending operations per signer), before the fork.

### History

- 2026-11-25: reported and executed (study eip-8151-impact, area S: ERC-4337 validation frames, real bundles replayed).
- 2026-11-25: reviewed by a refuter agent; operation counts tied to the replay record, the ERC-7562 premise given a check; settled.
- 2026-12-13: #2367: the replay checks of this bundle are gone; the pinned record the card already cites (`executed`) holds all its runs, now also for notes (#2320).
- 2026-12-18: rewritten for the amended EIP-8151.
