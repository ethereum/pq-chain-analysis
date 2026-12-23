---
id: ownbitmultisigproxy-69d5e356-wallets-fixed-signers
format: 2
title: Ownbit 2-of-3 wallet locks its funds if two owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code; owners can move the funds first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x69d5e356dc0b527566fd8204b36b9d855b36080d#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 173748
  basis: held
activity: {}
impact: funds-locked
action: Move this wallet's funds to a new wallet before a second of its three owners moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  line: 121
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner
  lines:
  - 132
  - 135
  for:
  - evidence-1
  - what
- id: required
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: require(vs.length >= required);
  says: at least required signatures are needed
  line: 116
  for:
  - evidence-1
- id: init-once
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: require(owners.length == 0, "Already initialized");
  says: initialize refuses once owners exist
  lines:
  - 47
  - 58
  for:
  - what
- id: const-impl
  source: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  fn: implementation()(address)
  says: this address runs the Ownbit implementation
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  for:
  - what
- id: owners
  call: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  fn: getOwners()(address[])
  says: the wallet has three owners
  is:
  - '0x5ec5e36a8185db08724f4919598fa6d735858e63'
  - '0x69e8b843b1b8641bae6e75f355f60b59c8050f54'
  - '0xa985c7ef876e2f81e39f445949d52191dcaecee3'
  for:
  - action
  - evidence-2
  - what
- id: required-call
  call: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  fn: getRequired()(uint256)
  says: two owner signatures are required
  is: 2
  for:
  - action
  - justification
  - what
- id: nonce-now
  call: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  fn: getSpendNonce()(uint256)
  says: the wallet has made 136 spends
  is: 136
  for:
  - what
- id: nonce-before
  call: '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  fn: getSpendNonce()(uint256)
  at: 25800000
  says: it had made 1 spend about 90 days before the block
  is: 1
  for:
  - what
- id: code1
  code: '0x5ec5e36a8185db08724f4919598fa6d735858e63'
  says: owner 1 has no code
  is: empty
  for:
  - evidence-2
- id: code2
  code: '0x69e8b843b1b8641bae6e75f355f60b59c8050f54'
  says: owner 2 has no code
  is: empty
  for:
  - evidence-2
- id: code3
  code: '0xa985c7ef876e2f81e39f445949d52191dcaecee3'
  says: owner 3 has no code
  is: empty
  for:
  - evidence-2
- id: no-add
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: addOwner(address)
  absent: true
  says: the implementation has no addOwner
  for:
  - what
- id: no-remove
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: removeOwner(address)
  absent: true
  says: the implementation has no removeOwner
  for:
  - what
- id: no-replace
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: replaceOwner(address,address)
  absent: true
  says: the implementation has no replaceOwner
  for:
  - what
- id: no-change
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: changeRequirement(uint256)
  absent: true
  says: the implementation has no changeRequirement
  for:
  - what
- id: no-1271
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no isValidSignature
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x69d5e356dc0b527566fd8204b36b9d855b36080d'
  says: the wallet holds 172,908.19 USDT
  is: 172908189074
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spend needs two ecrecover owner signatures (OwnbitMultiSigImplementation.sol:116,121,132-135); owners fixed, no owner-change, 1271 or timed exit; checks ok."
  claims: "495cc1ca55ac71832a15cda4f16567f2746e77543508e12f96c8467f97db7962"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only on ECDSA signatures from two of its three owners, fixed at deployment. An owner whose account takes real code stops counting; an EIP-7702 delegation still counts. It made 135 spends in the last 90 days.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two.
- [The wallet](https://etherscan.io/address/0x69d5e356dc0b527566fd8204b36b9d855b36080d#readProxyContract) has three owners, none with code, and holds 172,908 USDT.

## Reviewer notes

### Mechanism

The address is a proxy with a constant implementation (OwnbitMultiSigProxy.sol line 5). initialize (lines 47-58) refuses once owners exist and is the only writer of owners and required; addOwner, removeOwner, replaceOwner and changeRequirement are absent. _validSignature recovers each signature with ecrecover (line 121) and requires every recovered address to be an owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so two such owners leave fewer than the two needed.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function replacing owners or the threshold: absent from the implementation.
- Ruled out: an upgrade: the implementation is a constant.
- Ruled out: breaks under the change alone: no owner has code at the block.
- Ruled out: other copies: each has its own owners; this card speaks for this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
