---
id: simplemultisig-47a0b4fa-fixed-owner-keys
format: 2
title: Two forged keys empty this wallet, whose five owners can never change
status: candidate
severity: CRITICAL
justification: Two forged keys take everything; the owners were fixed at the start and can only pay the money out.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  name: SimpleMultiSig
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 2014231
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move everything to a wallet that checks post-quantum signatures before the owner keys can be recovered.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews: []
related:
- simplemultisig-9cbdbd7f-simplemultisig-owner-keys
checks:
- id: recover
  source: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 71
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: owner-only
  source: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 75
  has: if (!isOwner[recovered]) {
  says: each recovered address must be an owner
  for:
  - evidence-1
  - notes
- id: fixed
  source: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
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
  source: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 98
  has: if (executor != msg.sender && executor != address(0)) {
  says: an order that names no executor may be sent by anyone
  for:
  - notes
- id: threshold
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  fn: threshold()(uint256)
  is: 2
  says: two signatures are enough
  for:
  - what
  - evidence-1
  - justification
- id: owner-1
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x7afe0afa61d91d3d1b6d1e98baee9b98c1ef886f'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-1-plain
  code: '0x7afe0afa61d91d3d1b6d1e98baee9b98c1ef886f'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-2
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0xdeb643ef89f6242622cd9e47ae3511c83fef1998'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-2-plain
  code: '0xdeb643ef89f6242622cd9e47ae3511c83fef1998'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-3
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xe220d65c3093251178a8da6fe780b1f3777a3a55'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-3-plain
  code: '0xe220d65c3093251178a8da6fe780b1f3777a3a55'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-4
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xea4f008f009edac36e1cf4c68705695b812fe7c5'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-4-plain
  code: '0xea4f008f009edac36e1cf4c68705695b812fe7c5'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: owner-5
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xf8f64f5e4cecc8ae1455e88220089e217e69f9ee'
  says: one of the five owners
  for:
  - what
  - notes
- id: owner-5-plain
  code: '0xf8f64f5e4cecc8ae1455e88220089e217e69f9ee'
  is: empty
  says: that owner is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: two-keys
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  data: '0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000002d49c448f40e0b8fa09f5c946a9f548aba2b3c903ba7dafc71890517c483107e55d932c817ce18a0eb9d738ed7e9dc97b4d513659f231d11a54b61f2ecfce35350000000000000000000000000000000000000000000000000000000000000002218bf2aabd24176e53b8f69c771e5b8bedc5e759a76be74a9e337f9bf261ef86122f9fec862b06337d6aeaa3dadb34f508d2309225583b9d2567d47ed53cf3910000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000015d3ef78b5b00000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  override:
    '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151':
      stateDiff:
        '0xdb27e59bfe7d801425cc213e3256f8c507f4758699781319e2b203677fbfa333': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x7a784cbd3d750be30041fd46ec0f3b2ca8c7859e3190ec06a156916a13938d97': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: signed by two test owner keys, an order anyone sends moves all 1,500,000 USDT to an attacker
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key
  call: '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151'
  data: '0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030d400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000002d49c448f40e0b8fa09f5c946a9f548aba2b3c903ba7dafc71890517c483107e5991f713ae459b4c04db53cbc47e3f94d8cfee266bd148bce1c223133f263d6c10000000000000000000000000000000000000000000000000000000000000002218bf2aabd24176e53b8f69c771e5b8bedc5e759a76be74a9e337f9bf261ef865fbfa7b1fca301a7b4ffae0a78d8fd1f90d5f8fdf7997f7d2ce234260a450e140000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000015d3ef78b5b00000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  override:
    '0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151':
      stateDiff:
        '0xdb27e59bfe7d801425cc213e3256f8c507f4758699781319e2b203677fbfa333': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x7a784cbd3d750be30041fd46ec0f3b2ca8c7859e3190ec06a156916a13938d97': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x51c65eae'
  says: with one owner key and one other key the same order is refused
  for:
  - evidence-2
  - notes
- id: payer-threshold
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: threshold()(uint256)
  is: 3
  says: the wallet that pays this one in, 0x9cbdbd7f, needs three of its own five owners
  for:
  - notes
- id: payer-no-shared
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: isOwner(address)(bool)
  args:
  - '0x7afe0afa61d91d3d1b6d1e98baee9b98c1ef886f'
  is: false
  says: the first owner here is no owner there; neither are the other four
  for:
  - notes
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151"]
  is: 1499999996763
  says: "the wallet holds 1.5 million USDT"
  for: [what, notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151"]
  is: 499999998172
  says: "and 0.5 million USDC"
  for: [what, notes]
---

## What happens

This wallet pays out on two ECDSA signatures of its five owners, sent by anyone. A quantum attacker who recovers two of those keys can take everything it holds, about $1.5 million in USDT and $0.5 million in USDC. The owners were set once, so no key can be replaced.

## Evidence

- [execute](https://etherscan.io/address/0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151#code) recovers each signature with ecrecover, wants an owner each time, and needs two.
- In a simulation, two test owner keys make [the wallet](https://etherscan.io/address/0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151) send all its USDT to an attacker; with one owner key the order is refused.
- The owners are written in the [constructor](https://etherscan.io/address/0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

execute hashes the destination, value, data, nonce, executor and gas limit under EIP-712 and calls validateSignatures, which runs ecrecover on each signature and wants strictly rising owner addresses. It then calls the destination. An order whose executor is the zero address may be sent by anyone. No signature is asked by ERC-1271, so an owner whose account takes real code can't sign here in another way.

### Checks

- eth_getCode at block 26,740,000: 4,607 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x47a0b4fa5711e22dd11c7893f373c5ee0d48c151: verified, name SimpleMultiSig
- value at block 26,740,000: 2.78 ETH + 4 priced tokens = $2,014,231
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the owners, and the owners paying the money out is no fix. It would be MEDIUM if the money is shown to be the owners' own.
- Whose money: 210 of its last payments in come from 0x9cbdbd7f, a wallet of the same code with other owners, and it pays many different accounts. None of this ties the money to an owner here, by the test of #6497 (Etherscan, last 1,000 transfers).
- The simulation makes two test keys owners with an override; the wallet runs its real code.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed with its checks and runs (#209).
- 2027-01-01: a check for both amounts on the front (#209).

### Questions

- Whose money does this wallet hold?
