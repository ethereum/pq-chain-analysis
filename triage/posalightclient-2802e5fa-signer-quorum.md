---
id: posalightclient-2802e5fa-signer-quorum
format: 2
title: "Darwinia light client imports roots on three relayers' ECDSA keys"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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
