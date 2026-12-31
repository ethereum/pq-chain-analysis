---
id: simplemultisig-9cbdbd7f-simplemultisig-owner-keys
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
  address: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  name: SimpleMultiSig
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9cbdbd7fa768ad6e9546ff57238722fa9b925329#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 36353330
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
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 71
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: owner-only
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 75
  has: if (!isOwner[recovered]) {
  says: each recovered address must be an owner
  for:
  - evidence-1
  - notes
- id: fixed
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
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
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 98
  has: if (executor != msg.sender && executor != address(0)) {
  says: an order that names no executor may be sent by anyone
  for:
  - notes
- id: threshold
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are enough
  for:
  - what
  - evidence-1
  - justification
- id: owner-1
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x1c2d661d959d952048c0b7aa5841cedaf4f4bdcb'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-1-plain
  code: '0x1c2d661d959d952048c0b7aa5841cedaf4f4bdcb'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-2
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x3bfde25b0f39a15a4e2bcb61eac2a1c97b4842cd'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-2-plain
  code: '0x3bfde25b0f39a15a4e2bcb61eac2a1c97b4842cd'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-3
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xba7d68f3aed42268bd3339af17a9d067866ec087'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-3-plain
  code: '0xba7d68f3aed42268bd3339af17a9d067866ec087'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-4
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xda80812a37a78ec3e462d183029024a838937a23'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-4-plain
  code: '0xda80812a37a78ec3e462d183029024a838937a23'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-5
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xf083e8c8a561ee373bcc90dab52446e69ad905df'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-5-plain
  code: '0xf083e8c8a561ee373bcc90dab52446e69ad905df'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: enough-keys
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000286a170fa8d43952afb000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000378f601a7228f2006c64c00e0432a9fa9f9af59b065890426abcc03db23b87bdfc490801abe320d227e87764e8bdf78f8ac9af8f7ec1622d96c841493a6ea02006175eec9f871ff303e3f83ccec52daea37c3f248e2dd93b225820424f8adbaf4000000000000000000000000000000000000000000000000000000000000000338fc0dab36517ec449ebdcc1bf25e576262b301939c7b173f0a286ad7740ce041c9e5363a701f11fbdbcfc2f79a217b1c1a27fc47c30db4c2569e5e9d0f1f86d337cf64456b266f06b0d49cc8e6b85d97a3f0f643820b9c577c74b619dee45570000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  override:
    '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329':
      stateDiff:
        '0xdb27e59bfe7d801425cc213e3256f8c507f4758699781319e2b203677fbfa333': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x7a784cbd3d750be30041fd46ec0f3b2ca8c7859e3190ec06a156916a13938d97': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x43604819289d63c7f8d4090cebf15e6bff47ab528e5ae159fb70c8327f0efaee': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: signed by three test owner keys, an order anyone sends moves all 11,928 ETH to an attacker
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key-short
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000286a170fa8d43952afb000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000378f601a7228f2006c64c00e0432a9fa9f9af59b065890426abcc03db23b87bdfc490801abe320d227e87764e8bdf78f8ac9af8f7ec1622d96c841493a6ea0200dac8f43cac80bb06c3955514e641dc2cc7659da0fea07d806dda5d652bc873d9000000000000000000000000000000000000000000000000000000000000000338fc0dab36517ec449ebdcc1bf25e576262b301939c7b173f0a286ad7740ce041c9e5363a701f11fbdbcfc2f79a217b1c1a27fc47c30db4c2569e5e9d0f1f86d21d0ea9e3b9960a908c5cd97a1b7914aaed70fddbec1678ac096b8cd85d45d130000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  override:
    '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329':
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

This wallet pays out on three ECDSA signatures of its five owners, sent by anyone. A quantum attacker who recovers three of those keys can take everything it holds. The owners were set once, so no key can be replaced.

## Evidence

- [execute](https://etherscan.io/address/0x9cbdbd7fa768ad6e9546ff57238722fa9b925329#code) recovers each signature with ecrecover, wants an owner each time, and needs three.
- In a simulation, three test owner keys make [the wallet](https://etherscan.io/address/0x9cbdbd7fa768ad6e9546ff57238722fa9b925329) send all its ETH to an attacker; with one owner key fewer the order is refused.
- The owners are written in the [constructor](https://etherscan.io/address/0x9cbdbd7fa768ad6e9546ff57238722fa9b925329#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

execute hashes the destination, value, data, nonce, executor and gas limit under EIP-712 and calls validateSignatures, which runs ecrecover on each signature and wants strictly rising owner addresses. It then calls the destination. An order whose executor is the zero address may be sent by anyone. No signature is asked by ERC-1271, so an owner whose account takes real code can't sign here in another way.

### Checks

- eth_getCode at block 26,740,000: 4,607 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x9cbdbd7fa768ad6e9546ff57238722fa9b925329: verified, name SimpleMultiSig
- value at block 26,740,000: 11,928.23 ETH + 14 priced tokens = $36,353,330
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the owners, and the owners paying the money out is no fix. It would be MEDIUM if the money is shown to be the owners' own.
- Whose money: 256 accounts paid it in, none of them more than 7.2% by value, among the last and the first 1,000 transfers of each kind; six of the eight largest are contracts that run the same code. No owner is among them, and none sent an owner its first ETH, so no test of #6497 is met (Etherscan).
- The simulation makes test keys owners with an override; the wallet runs its real code.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-26: value recounted with the prices of #5500.
- 2026-12-30: MEDIUM to CRITICAL (step 4 and #6482, the census on #6612): `whose: users` rested on where a payout goes, not on whose money it is. Checks, runs and value written again at block 26,740,000; back to a candidate.

### Questions

- Whose money does this wallet hold?
