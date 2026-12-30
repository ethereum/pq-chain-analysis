---
id: simplemultisig-c82abe4d-simplemultisig-owner-keys
format: 2
title: Three forged keys empty this wallet, whose owners can never change
status: candidate
severity: CRITICAL
justification: Three forged keys take everything; the owners were fixed at the start and can only pay the money out.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  name: SimpleMultiSig
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc82abe4dfa94b9b5453d31274fb7500459a0d12d#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 26134043
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move everything to a wallet that checks post-quantum signatures before the owner keys can be recovered.
evidence_level: executed
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (full Sourcify source, owner/threshold reads, deployer's 3,146 creations grouped by code hash)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
related: []
checks:
- id: recover
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 71
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: owner-only
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 75
  has: if (!isOwner[recovered]) {
  says: each recovered address must be an owner
  for:
  - evidence-1
  - notes
- id: fixed
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 56
  has: ownersArr = owners_;
  says: the owners are written in the constructor and nowhere else
  for:
  - what
  - evidence-3
  - justification
  - action
- id: open
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 98
  has: if (executor != msg.sender && executor != address(0)) {
  says: an order that names no executor may be sent by anyone
  for:
  - notes
- id: threshold
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are enough
  for:
  - what
  - evidence-1
  - justification
- id: owner-1
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x141894514a9c17a3345ee457a09da0088ba27216'
  says: one of the six owners
  for:
  - what
  - notes
- id: owner-1-plain
  code: '0x141894514a9c17a3345ee457a09da0088ba27216'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-2
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x23adb7c9810f99c44cd5b35b9e6929f6cec543ba'
  says: one of the six owners
  for:
  - what
  - notes
- id: owner-2-plain
  code: '0x23adb7c9810f99c44cd5b35b9e6929f6cec543ba'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-3
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x397f3ab15deff0a5b60b533d14c61fb7043cb6ce'
  says: one of the six owners
  for:
  - what
  - notes
- id: owner-3-plain
  code: '0x397f3ab15deff0a5b60b533d14c61fb7043cb6ce'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-4
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xbd3139268b1f531e6e7cff1d9f980497b3943b24'
  says: one of the six owners
  for:
  - what
  - notes
- id: owner-4-plain
  code: '0xbd3139268b1f531e6e7cff1d9f980497b3943b24'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-5
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xc549dc75f8fc175616dc8a11534130a74159f284'
  says: one of the six owners
  for:
  - what
  - notes
- id: owner-5-plain
  code: '0xc549dc75f8fc175616dc8a11534130a74159f284'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-6
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  is: '0xcbde3ab8ec6595e8e083b2b167d2a8d01c724422'
  says: one of the six owners
  for:
  - what
  - notes
- id: owner-6-plain
  code: '0xcbde3ab8ec6595e8e083b2b167d2a8d01c724422'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: enough-keys
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000314df18409de9ab0000000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000035d06f6c50f61269baf61b243380fa79869a5ef58129c56e76fa79c37d5b332db357e2c8a3ff82d265b59f66a1a73ed98e785301c2fa3b0e68a224e61219de5c161f1d3d9077efa1f69325a2e6e4a6df5793060f03c177f42719f5355aa88fa1b000000000000000000000000000000000000000000000000000000000000000352f50a73ac240d21c5b5214eb790e85392cf14845f998e4c9aadae8fc763dbe961005f5bee868599d29beadd6fa663f3de363897e4cb10579553fcabfdcb023d5e98a7f1efa436138fa6178d2bfeeb12c4678d3af728bff665b3ddd3f3fec2440000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  override:
    '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d':
      stateDiff:
        '0xdb27e59bfe7d801425cc213e3256f8c507f4758699781319e2b203677fbfa333': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x7a784cbd3d750be30041fd46ec0f3b2ca8c7859e3190ec06a156916a13938d97': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x43604819289d63c7f8d4090cebf15e6bff47ab528e5ae159fb70c8327f0efaee': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: signed by three test owner keys, an order anyone sends moves all 14,552 ETH to an attacker
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key-short
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000314df18409de9ab0000000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000035d06f6c50f61269baf61b243380fa79869a5ef58129c56e76fa79c37d5b332db357e2c8a3ff82d265b59f66a1a73ed98e785301c2fa3b0e68a224e61219de5c1e2ea06f63fa64dffc897fd3e437073154e984bac1ddf4ee6c7f8441cd82d6a02000000000000000000000000000000000000000000000000000000000000000352f50a73ac240d21c5b5214eb790e85392cf14845f998e4c9aadae8fc763dbe961005f5bee868599d29beadd6fa663f3de363897e4cb10579553fcabfdcb023d1efae71142e17cb795e19bea2e54162cf815f95ae9c4ec12c490d2e6209af6ef0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  override:
    '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d':
      stateDiff:
        '0xdb27e59bfe7d801425cc213e3256f8c507f4758699781319e2b203677fbfa333': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x7a784cbd3d750be30041fd46ec0f3b2ca8c7859e3190ec06a156916a13938d97': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x43604819289d63c7f8d4090cebf15e6bff47ab528e5ae159fb70c8327f0efaee': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x51c65eae'
  says: with one owner key fewer the same order is refused
  for:
  - evidence-2
  - notes
---

## What happens

This wallet pays out on three ECDSA signatures of its six owners, sent by anyone. A quantum attacker who recovers three of those keys can take everything it holds. The owners were set once, so no key can be replaced.

## Evidence

- [execute](https://etherscan.io/address/0xc82abe4dfa94b9b5453d31274fb7500459a0d12d#code) recovers each signature with ecrecover, wants an owner each time, and needs three.
- In a simulation, three test owner keys make [the wallet](https://etherscan.io/address/0xc82abe4dfa94b9b5453d31274fb7500459a0d12d) send all its ETH to an attacker; with one owner key fewer the order is refused.
- The owners are written in the [constructor](https://etherscan.io/address/0xc82abe4dfa94b9b5453d31274fb7500459a0d12d#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

execute hashes the destination, value, data, nonce, executor and gas limit under EIP-712 and calls validateSignatures, which runs ecrecover on each signature and wants strictly rising owner addresses. It then calls the destination. An order whose executor is the zero address may be sent by anyone. No signature is asked by ERC-1271, so an owner whose account takes real code can't sign here in another way.

### Checks

- eth_getCode at block 26,740,000: 4,607 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xc82abe4dfa94b9b5453d31274fb7500459a0d12d: verified, name SimpleMultiSig
- value at block 26,740,000: 14,552.11 ETH + 6 priced tokens = $26,134,043
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the owners, and the owners paying the money out is no fix. It would be MEDIUM if the money is shown to be the owners' own.
- Whose money: 93% by value came from 0x9cbdbd7f, a wallet of the same code with other owners, whose own money nobody has named, and 7% from the contract 0xcc6fcfb8. Neither needs an owner of this wallet, so no test of #6497 is met (Etherscan, every transfer).
- The simulation makes test keys owners with an override; the wallet runs its real code.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-30: MEDIUM to CRITICAL (step 4 and #6482, the census on #6612): `whose: users` rested on where a payout goes, not on whose money it is. Checks, runs and value written again at block 26,740,000; back to a candidate.

### Questions

- Whose money does this wallet hold?
