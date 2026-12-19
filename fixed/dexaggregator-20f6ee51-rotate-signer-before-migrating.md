---
id: dexaggregator-20f6ee51-rotate-signer-before-migrating
format: 2
title: Router's quote-signing keys must stay plain or be replaced before migrating
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a listed quote key's account takes real code; another key is listed and the live owner
  can list more.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  name: DexAggregator
  code: verified
  code_url: https://etherscan.io/address/0x20f6ee51340adeed01a59b0e65cb3703f3dc860c#code
  copies: 1
  admin: '0x9f2efccb4041236c7b683521de9459958977f694'
value:
  usd: 95
  basis: held
activity:
  txs_90d: 44815
impact: liveness
action: Sign quotes with the other listed key, or list a new one with updateInternalCaller, before the current key's
  account takes real code.
evidence_level: source
checks:
- id: swap-verify
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/DexAggregator.sol
  lines:
  - 315
  - 318
  has: address fromAddress = verifyBackendSignature(swapData);
  says: swapWithBackendSignature checks the backend signature first
  for:
  - what
- id: estimate-verify
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/DexAggregator.sol
  lines:
  - 303
  - 308
  has: address fromAddress = verifyBackendSignature(swapData);
  says: estimateSwapGas checks it too
  for:
  - what
- id: recover
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/libraries/LibRouter.sol
  line: 227
  has: address internalCaller = recoverSigner(digest, r, s, v);
  says: the signer of the quote is recovered
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/libraries/LibRouter.sol
  line: 145
  has: signer = ecrecover(hash, v, r, s);
  says: the recovery is plain ecrecover
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 146
  - 147
  has: revert InvalidSignature();
  says: a zero recovery reverts
  for:
  - what
- id: listed-check
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/libraries/LibRouter.sol
  lines:
  - 230
  - 235
  has: if iszero(eq(sload(keccak256(0, 0x40)), 1)) {
  says: the recovered address must have the value 1 in the internal-callers mapping, or the call reverts
  for:
  - evidence-1
  - what
- id: listed
  call: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  fn: internalCallers(address)(bool)
  args:
  - '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: 'true'
  says: 0x28de4113...42e9 is a listed internal caller
  for:
  - evidence-2
  - justification
  - what
- id: listed-slot
  storage: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  slot: '0xfb5a4cc411d7051d21d58abe3fc773796e1eabbd030d116fa7d3e33ad14f129f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its entry in the mapping at slot 2, the slot verifySignature reads, is 1
  for:
  - notes
- id: signer-code
  code: '0x28de4113921bd79388b0ef80a259f871977442e9'
  is: empty
  says: the listed key has no code at the block
  for:
  - evidence-2
- id: set-caller
  source: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  file: contracts/DexAggregator.sol
  lines:
  - 41
  - 45
  has: internalCallers[caller] = value;
  says: the owner's updateInternalCaller lists or delists a key
  for:
  - action
  - justification
  - what
- id: set-caller-call
  call: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  data: '0x519a98e000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9f2efccb4041236c7b683521de9459958977f694'
  is: 0x
  says: the owner can list a new key
  for:
  - action
  - justification
- id: set-caller-other
  call: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  data: '0x519a98e000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot
  for:
  - justification
- id: owner
  call: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  fn: owner()(address)
  is: '0x9f2efccb4041236c7b683521de9459958977f694'
  says: the owner is 0x9f2efccb...f694
  for:
  - action
  - justification
- id: owner-code
  code: '0x9f2efccb4041236c7b683521de9459958977f694'
  is: empty
  says: the owner is a plain account
  for:
  - justification
- id: owner-nonce
  nonce: '0x9f2efccb4041236c7b683521de9459958977f694'
  is: 4
  says: the owner has sent four transactions
  for:
  - justification
- id: tx-swap
  tx: '0xcafedeec4de4a016e81be4ddc5f56b5860e1e2a19df5ff4affc0ec59baa20884'
  to: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  ok: true
  says: a real signed swap sent to this router succeeded
  for:
  - evidence-2
- id: second-listed
  call: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  fn: internalCallers(address)(bool)
  args:
  - '0xea611269e6be12404f636143f16e2aa5486c8209'
  is: 'true'
  says: a second quote key is listed at the block
  for:
  - what
- id: second-code
  code: '0xea611269e6be12404f636143f16e2aa5486c8209'
  is: empty
  says: the second listed key is a plain account that can sign today
  for:
  - what
- id: second-log
  logs: '0x20f6ee51340adeed01a59b0e65cb3703f3dc860c'
  topic: '0xa71618a9ed4e81ce27edc2700d38db549c32abb5e4f32ec57f791151030fbc45'
  from: 25021777
  to: 25021777
  has: ea611269e6be12404f636143f16e2aa5486c8209
  says: the owner listed 0xea61...8209 together with 0x28de...42e9 (UpdateInternalCaller)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-20f6ee51, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: false that swaps revert until the owner lists a new key. A second quote key, 0xea611269e6be12404f636143f16e2aa5486c8209,
    is already listed (no code), so the backend can sign with it at once. Say: ''If a listed key''s account takes
    real code, its quotes stop recovering; swaps keep working only with quotes from the other listed key, 0xea61...8209,
    or a key the owner lists.''; title and justification: they speak of one quote key. Say ''Router''s quote-signing
    keys must stay plain accounts, or be (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexAggregator: both swap functions need a quote ECDSA-signed by a listed internal caller (no
    ERC-1271); users'' own swaps, so not the automation ruling; two keys are listed (0x28de, 0xea61), both plain;
    the live owner can list more. LOW -> INFORMATIONAL PQ-17, liveness. Refuter''s second-key fixes (what-2, title,
    justification, action) applied by the reader with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

Swaps through this router need a quote signed with ECDSA by a key the owner lists as an internal caller. If a listed key's account takes real code, its quotes stop recovering; swaps keep working with quotes from the other listed key 0xea61...8209 or a new one. An EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x20f6ee51340adeed01a59b0e65cb3703f3dc860c#code) recovers the quote's signer and reverts unless it is a listed internal caller.
- [A signed swap](https://etherscan.io/tx/0xcafedeec4de4a016e81be4ddc5f56b5860e1e2a19df5ff4affc0ec59baa20884) succeeded; the listed key 0x28de4113...42e9 has no code.

## Reviewer notes

### Mechanism

swapWithBackendSignature (0x46ec278a) and estimateSwapGas both call verifyBackendSignature, which builds the EIP-712 Swap message (router, caller, recipient, assets, deadline, amounts, consumer id, fees) and calls LibRouter.verifySignature with storage slot 2, the internalCallers mapping. verifySignature recovers r, s, v from calldata with ecrecover (recoverSigner reverts on a zero result) and reverts with InvalidSignature unless internalCallers[signer] == 1. The owner (Ownable2Step) sets entries with updateInternalCaller. The key 0x28de4113...42e9 is listed and was the only address recovered in the study's two-week window.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route: recoverSigner calls ecrecover only, and verifySignature checks the mapping entry of the recovered address; nothing asks a signer with code.
- Ruled out: A direct path: both public swap functions go through verifyBackendSignature; swap itself is private, and transfer, transferMany and multicall are limited to fund managers and the owner.
- Ruled out: A dead owner: 0x9f2efccb...f694 has no code and nonce 4; updateInternalCaller succeeds from it and reverts from another address.
- Ruled out: A gas failure: the family's replay 0xd1e5829417682521a50c1d66878c906490da7c871286f3650022c8b9fb320f10 succeeds under EIP-8151 alone.
- Ruled out: Whose money: the router holds about $95 of leftover tokens and ETH that fund managers can move; no check shows whose it is.
- Ruled out: The old LOW rating: the key holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
