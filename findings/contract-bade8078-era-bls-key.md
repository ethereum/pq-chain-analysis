---
id: contract-bade8078-era-bls-key
format: 2
title: A per-era BLS group key, read by a Merkle-trie state verifier, is forgeable
status: confirmed
severity: CRITICAL
justification: "A forged era signature releases the orders its settlement contract holds; nobody can point that contract elsewhere."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbade807877e7828d237b50930458dd144c2e2adc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbade807877e7828d237b50930458dd144c2e2adc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Open no orders here; deploy the settlement contract again with a post-quantum committee check."
evidence_level: bytecode
checks:
- id: era-count
  call: "0xbade807877e7828d237b50930458dd144c2e2adc"
  fn: eraCount()(uint256)
  is: 1
  says: the contract holds exactly one era's key material
  for:
  - what
- id: era-key
  call: "0xbade807877e7828d237b50930458dd144c2e2adc"
  data: "0x818036450000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000007fa00000000000000000000000000000000165c963881c718216e3e4570a307c08885af55c274f19488f709afe021ca3d9e567138ab097860d9146e895407bea182000000000000000000000000000000000627d33753b0d90a8eae75363d6b393ab9204076545b3af6caf831903e4bedde4374f1106551b481fb5ea35e59d51c920000000000000000000000000000000000e621a922b2e8db6123b287168358cddb48998e6d49db284ac0a99b68add2c9de231d9cd44cac172b2c38f287310a980000000000000000000000000000000006c666b96c59d6f04ae5ba72948b9a9de47c8536460f44394e1ca18489f4e38ae56e2dc1296b7abe9835040f3df6a4b5"
  says: era(0) returns an epoch length and 288 bytes of BLS12-381 point material (a committee's public key)
  for:
  - what
  - evidence-1
- id: caller
  call: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  fn: owner()(address)
  is: "0xbaca281c402e340f2cd26cd3438dd5367b75ccb2"
  says: the contract calling this era key has a live owner key
  for:
  - notes
- id: caller-constant
  bytecode: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  has: 000000000000000000000000bade807877e7828d237b50930458dd144c2e2adc
  says: the caller embeds the era address as a zero-padded PUSH32 constant, so its era source is baked into the code, not read from storage
  for:
  - justification
  - action
  - notes
  - evidence-2
- id: not-proxy
  code: "0xbade807877e7828d237b50930458dd144c2e2adc"
  is: contract
  bytes: 8766
  says: the address is not a proxy
  for:
  - justification
- id: no-owner
  call: "0xbade807877e7828d237b50930458dd144c2e2adc"
  data: "0x8da5cb5b"
  reverts: true
  says: this contract itself exposes no owner function
  for:
  - justification
- id: "takes-orders"
  bytecode: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  has: "6323b872dd"
  says: "the settlement contract's code calls transferFrom, which pulls an order's tokens in"
  for:
  - what
  - notes
  - justification
- id: "order-entry"
  bytecode: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  has: "636f79c3de"
  says: "it has the entry 0x6f79c3de that opens an order"
  for:
  - what
  - notes
- id: "open-now"
  call: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  fn: "paused()(bool)"
  is: false
  says: "it is not paused at the block"
  for:
  - justification
  - notes
- id: "verifier-named"
  call: "0x7dc442c0ad12af655620a3f574fc2fb3aa54f524"
  fn: "VERIFIER()(address)"
  is: "0xbade807877e7828d237b50930458dd144c2e2adc"
  says: "it names this contract as its verifier"
  for:
  - what
  - justification
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: era-count and era-key show the single BLS era; caller-constant shows the address baked into the caller's code; every claim is check-backed and no other finding covers this address."
  claims: "0fedfecffbda2d5f7b04d8452b964da47073c1bae67c7e271afe58e730b44fce"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 16 checks pass; the era key contract has no owner, and its settlement caller embeds this address as a constant and takes orders."
  claims: "967179d8741318ccf4760f513984eca106ddd443aa6d2d34c68cc85ace2cba54"
related: []
---

## What happens

This standalone contract stores one era's BLS12-381 committee public key. A settlement contract that takes users' orders in tokens reads it before it settles one. A quantum computer that recovers the committee's key can forge the signature behind a settlement and take the orders held there.

## Evidence

- [`eraCount()`](https://etherscan.io/address/0xbade807877e7828d237b50930458dd144c2e2adc#readContract) returns 1, and `era(0)` returns 288 bytes of BLS12-381 point material alongside an epoch length.
- [The caller](https://etherscan.io/address/0x7dc442c0ad12af655620a3f574fc2fb3aa54f524#code) embeds this address as a zero-padded constant in its runtime code; its era source is baked into its logic.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). This contract itself has no owner and is not a proxy, so it cannot be changed. Its only known caller, 0x7dc442c0 (a Merkle-trie state verifier by its decompiled code), embeds this address as a zero-padded PUSH32 constant in its runtime code, so the era source is part of the logic rather than a storage setting; its owner is the single key 0xbaca281c. No setter repoints the caller, so the only fix is a new deployment. The caller takes orders: 0x6f79c3de pulls the order's token from its sender, and 0xf1bd0bff settles an order after it reads the era key here. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. Neither address has transacted yet. The owner can pause it, which fixes nothing.

### Checks

- Header facts at block 26,590,000.
- Ruled out: this contract holds no ETH, and neither it nor its caller has ever transacted (explorer counters, re-read 2026-12-09).
- The caller's decompiled code reads like a Merkle-trie state verifier; no verified source names it. Read from the decompiled code; no order was run.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,492,511, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: settled whether the caller can be repointed: the era address is a PUSH32 constant in the caller's code (bytecode check added) and its owner is one key, so the only fix is a new deployment. Severity unchanged.
- 2026-12-09: settled what the caller's dispute path gates: not establishable from unverified bytecode; nothing is known to move value today, so impact stays liveness.
- 2026-12-09: confirmed for #670 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): the caller is a settlement contract that takes orders; rated by design. Impact set to funds-loss.
