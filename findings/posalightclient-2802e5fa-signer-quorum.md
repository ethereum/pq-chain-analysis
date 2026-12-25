---
id: posalightclient-2802e5fa-signer-quorum
format: 2
title: "Darwinia light client imports roots on three relayers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged relayer keys import a fake message root; relayers can sign in new keys, not a new scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  name: "POSALightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the contracts that trust it to a light client that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  line: 437
  has: "current = ECDSA.recover(dataHash, signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  line: 438
  has: "require(current > last && relayers[current] != false, \"!signer\");"
  says: "each recovered address must be a stored relayer"
  for:
  - evidence-1
  - what
- id: "threshold"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "get_threshold()(uint256)"
  is: "3"
  says: "three relayer signatures are required"
  for:
  - evidence-1
  - justification
  - action
- id: "count"
  storage: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  slot: "0x1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000005"
  says: "the relayer count is 5"
  for:
  - evidence-1
  - what
- id: "lastimport"
  tx: "0x09ef2aa32b2e0203db4d3a739f70c5d36060e86835611bfdcf1bc15985cbd08e"
  to: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  ok: true
  says: "the transaction at block 19,437,736 that imported the current message root"
  for:
  - evidence-2
- id: "lastroot"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "block_number()(uint256)"
  is: "2266720"
  says: "the stored Darwinia block number is still the one that import set"
  for:
  - evidence-2
- id: "import"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  lines: [501, 514]
  has: "_check_relayer_signatures(commitment_hash, signatures);"
  says: "import_message_commitment stores a new message root only after the relayer signature check"
  for:
  - what
- id: "swap"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  lines: [342, 355]
  has: "_verify_relayer_signatures(SWAP_RELAYER_SIG, abi.encode(_prevRelayer, _oldRelayer, _newRelayer), _signatures);"
  says: "swap_relayer replaces a relayer when the current relayers sign it"
  for:
  - justification
  - action
- id: "team"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  line: 1
  has: "// Verified by Darwinia Network"
  says: "the verified source names Darwinia Network"
  for:
  - notes
- id: "previmport"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "block_number()(uint256)"
  at: 19437735
  is: "2255560"
  says: "one block earlier the stored Darwinia block number was 2,255,560, so the root changed at block 19,437,736"
  for:
  - notes
  - what
  - justification
- id: "added"
  logs: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  topic: "0xd68caa126e02d8ca92285deaa53a0d5d4f692e587b00422ce504661cc74361bc"
  from: 17129468
  to: 17129468
  count: 5
  says: "five relayers were added at deployment"
  for:
  - notes
  - what
  - justification
- id: "nonce"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "nonce()(uint256)"
  is: "0"
  says: "the relayer set has never been changed: every change increments the nonce"
  for:
  - notes
  - what
  - justification
- id: "r1"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "is_relayer(address)(bool)"
  args: ["0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9"]
  is: "true"
  says: "0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9 is a relayer"
  for:
  - notes
  - what
  - justification
- id: "c1"
  code: "0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9"
  is: "empty"
  says: "relayer 0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9 has no code"
  for:
  - notes
  - what
  - justification
- id: "r2"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "is_relayer(address)(bool)"
  args: ["0x7c9b3d4cfc78c681b7460acde2801452aef073a9"]
  is: "true"
  says: "0x7c9b3d4cfc78c681b7460acde2801452aef073a9 is a relayer"
  for:
  - notes
  - what
  - justification
- id: "c2"
  code: "0x7c9b3d4cfc78c681b7460acde2801452aef073a9"
  is: "empty"
  says: "relayer 0x7c9b3d4cfc78c681b7460acde2801452aef073a9 has no code"
  for:
  - notes
  - what
  - justification
- id: "r3"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "is_relayer(address)(bool)"
  args: ["0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8"]
  is: "true"
  says: "0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8 is a relayer"
  for:
  - notes
  - what
  - justification
- id: "c3"
  code: "0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8"
  is: "empty"
  says: "relayer 0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8 has no code"
  for:
  - notes
  - what
  - justification
- id: "r4"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "is_relayer(address)(bool)"
  args: ["0x3e25247cff03f99a7d83b28f207112234fee73a6"]
  is: "true"
  says: "0x3e25247cff03f99a7d83b28f207112234fee73a6 is a relayer"
  for:
  - notes
  - what
  - justification
- id: "c4"
  code: "0x3e25247cff03f99a7d83b28f207112234fee73a6"
  is: "empty"
  says: "relayer 0x3e25247cff03f99a7d83b28f207112234fee73a6 has no code"
  for:
  - notes
  - what
  - justification
- id: "r5"
  call: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  fn: "is_relayer(address)(bool)"
  args: ["0x2eabe5c6818731e282b80de1a03f8190426e0dd9"]
  is: "true"
  says: "0x2eabe5c6818731e282b80de1a03f8190426e0dd9 is a relayer"
  for:
  - notes
  - what
  - justification
- id: "c5"
  code: "0x2eabe5c6818731e282b80de1a03f8190426e0dd9"
  is: "empty"
  says: "relayer 0x2eabe5c6818731e282b80de1a03f8190426e0dd9 has no code"
  for:
  - notes
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five relayer keys, threshold 3, set never changed, no owner: read at the block; MEDIUM per step 3."
  claims: "07e3c37455b9f912dbc32d1d1695718a4c66e9bfc8c7f4e52c819a562a076c5e"
related:
- posalightclient-2802e5fa-rotate-signer-before-migrating
---

## What happens

This light client imports message roots from the Darwinia chain when three of its five relayers have signed them with ECDSA. A quantum attacker who derives three keys can import a false root and fake messages to contracts that trust it.

## Evidence

- [_check_n_signatures](https://etherscan.io/address/0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839#code) recovers each signature and requires a stored relayer; 3 of 5 must sign.
- [Last import](https://etherscan.io/tx/0x09ef2aa32b2e0203db4d3a739f70c5d36060e86835611bfdcf1bc15985cbd08e), block 19,437,736 (March 2024); the stored root is still the one it set.

## Reviewer notes

### Mechanism

import_message_commitment (lines 501-516) requires the commitment's nonce to equal the stored nonce, then _check_relayer_signatures (409-419) builds an EIP-712 hash and _check_n_signatures (426-441) recovers threshold signatures with ECDSA.recover (ecrecover, all gas forwarded) and requires each recovered address to be a stored relayer, in ascending order. The relayer set changes only through add_relayer, remove_relayer, swap_relayer and change_threshold, each approved by threshold relayer signatures through the same check (387-403). There is no owner, admin or upgrade path. The relayer nonce is 0, so the set was never changed. Rated MEDIUM (exposure rubric, step 3): the contracts that read it have to switch to a new light client.

### Checks

- eth_getCode at block 26,700,000: 6,213 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839: verified, name POSALightClient
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the five relayers, their accounts, the threshold, the relayer nonce and the last import read at the block; MEDIUM kept (exposure rubric, step 3: no owner or upgrade, so readers switch to a new light client).