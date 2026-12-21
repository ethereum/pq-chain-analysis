---
id: entrypoint-00000000-bundle-signer-code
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
  address: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  name: "EntryPoint"
  project: eth-infinitism
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 110972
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
  source: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  file: contracts/core/EntryPoint.sol
  line: 584
  has: "AA34 signature error"
  says: "a failed signature check of any operation reverts the whole handleOps call"
  for: [what, evidence-1]
- id: bundle-target
  tx: "0x8843c889f07730b5c3b7e316645dcda63bf5bae71e1b5639a9f3f3cde02a46a7"
  to: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  ok: true
  says: "the bundle was sent to this entry point and succeeded"
  for: [evidence-2]
- id: no-upgrade
  storage: "0x0000000071727de22e5e9d8baf0edac6f37da032"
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
- who: "parithosh:01a25a43-beea (Claude), issue #3978, UserOperationEvent over blocks 26,445,000-26,660,000 (2026-11-18 to 2026-12-18, 29.96 days), signer code and nonce read at block 26,660,000: Pimlico singleton paymaster signer 0x4337dd7891df2580890e4f6eab503465efeb6afe (paymaster 0x777777777777aec03fd955926dbf81597e66834c) 100,630 accounts, 344,402 ops (11,495 a day); Alchemy Gas Manager verifyingSigner 0x13dc4c4458941ef33e02c9b5a34c4d55b6f5dbc2 (paymaster 0x2cc0c7981d846b9f2a16276556f6e8cb52bfb633) 27,297 accounts, 79,682 ops (2,660 a day); both EOAs, no code, nonce 0"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
  pattern: PQ-23
- who: "parithosh:01a25f3a-cd7a (Zhipu GLM), issue #4005, paymasterAndData recovered per op over the same blocks, signer sets read at block 26,660,000. SingletonPaymasterV7 0xe6f6b1a4c77de44116f9e0e84b388cccf90bdc5b (ops relayed through verified TKGasStation 0x5af5194b4b0909eb978e3cf1e25333852277f07d): 203 ops (7 a day), 2 senders, all 200 sampled ops signed by 0x69dced15e333abebc7915c5e021e6b7bcb7e661a, its only registered signer since deployment (constructor array; no SignerAdded or SignerRemoved events ever), EOA, no code, nonce 0. Circle SponsorPaymaster 0x03df76c8c30a88f424cf3cbbc36a1ca02763103b: 3,387 ops (113 a day), 2,066 senders, all 240 sampled ops signed by registered 0xf194bde4a6961ebeae5e4baa0a69fb84bddd54c5. Pimlico SingletonPaymasterV7 0xfc7035c3013c1759ed0faeacc1bb6f094b2fc23d: 1,579 ops (53 a day), 415 senders, sampled split 172/173 registered 0x1e2dd8cde384812a2911d4b8a291d5a72f2c59a2, 1/173 0x579d38c85b82979df6daf3d1067f5b6d0cd728c7; unverified paymasters 0x00e13d60ac6d8dbc9786f77ef9f6696e8e2a075f (426 ops, 111 senders) and 0xd4b53c2ba502a91159685a7951ca44ad1dfa6fa1 (393 ops, 92 senders), twin code, have no signature path, so they are not PQ-23"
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
  claims: "feadb9e41beb6bd9dffc34799bc7faeab15c51c0ed83c1266dcfeefad5ea21bc"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The whole bundle reverts on one failed validation (whole-bundle) and the bundler pays; only the shared signer's own code could vouch, and warming it changes nothing because the empty answer comes from code. The rating is unchanged."
  claims: "983570103616fdc8e995def0ccc3b2df69bd37e5f1f0a9b3e9149b0c3c9bd6fe"
related: []
---

## What happens

Bundlers simulate operations first, trusting ecrecover reads no state. Under EIP-8151 it reads the signer's code: giving a shared signer code voids its pending operations, and this entry point reverts the whole bundle. The bundler pays; only the signer's code can vouch, and warming it does not help.

## Evidence

- Line 584 of the [verified source](https://sourcify.dev/server/repo-ui/1/0x0000000071727de22e5e9d8baf0edac6f37da032) reverts the whole bundle when one operation's signature check fails.
- A real bundle whose validations recover one paymaster's signer 5 times reverts when that signer has code, and passes with a delegation ([bundle](https://etherscan.io/tx/0x8843c889f07730b5c3b7e316645dcda63bf5bae71e1b5639a9f3f3cde02a46a7), [replay](https://github.com/CPerezz/pq-chain-analysis/blob/813db3ac5a6528abb0e1a8f26f92b2cd66390bd5/studies/eip-8151-impact/results/area-s/aa-bundle-replays.jsonl)).
- ERC-7562 lets validation call `0x01` because precompiles read no state ([rule OP-062](https://github.com/ethereum/ERCs/blob/63e961eda74ecb84dc224473452821eddbb451c2/ERCS/erc-7562.md?plain=1#L204-L206)).

## Reviewer notes

### Mechanism

`handleOps` validates every operation first, then executes. Validation calls the account and the paymaster, whose code recovers a signer; a failed check reverts the call with `FailedOp`, which ends the whole transaction. Bundlers avoid paying for that by simulating each operation and keeping only the ones that pass, and ERC-7562 bounds how many pending operations one state change can invalidate by limiting the storage validation reads. A precompile is treated as reading nothing. Under EIP-8151 the recovered address's code decides the answer, and no bundler tracks it: one transaction that gives a shared signer real code, landed after the last simulation, voids every pending operation that recovers it and makes any bundle carrying one of them revert. Anyone can set this up with their own key and many of their own accounts once keyed addresses can hold code (EIP-8298 or EIP-7851); a paymaster's operator or the owner of many accounts can do it with its own signer.

### Checks

- Replayed on the study's fork engine (execution-specs, only the precompile changed): bundle 0x8843c889f07730b5c3b7e316645dcda63bf5bae71e1b5639a9f3f3cde02a46a7 of block 26,438,000, sent to this entry point, its validations recovering 0x4337dd7891df2580890e4f6eab503465efeb6afe; 5 times (traced) with code at that signer it reverts after 214,362 gas; today and with a 7702 delegation it succeeds.
- Traced window (blocks 26,339,000 to 26,438,999): 153,474 distinct signers recovered in validation across the entry points; 60 paymasters recover one signer each.
- The fix is outside this contract: bundlers and ERC-7562 (track the recovered address, cap pending operations per signer), before the fork.

### History

- 2026-11-25: reported and executed (study eip-8151-impact, area S: ERC-4337 validation frames, real bundles replayed).
- 2026-11-25: reviewed by a refuter agent; operation counts tied to the replay record, the ERC-7562 premise given a check; settled.
- 2026-12-13: #2367: the replay checks of this bundle are gone; the pinned record the card already cites (`executed`) holds all its runs, now also for notes (#2320).
- 2026-12-18: rewritten for the amended EIP-8151.
