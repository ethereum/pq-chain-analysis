---
id: ownbitmultisigproxy-fc580708-wallets-fixed-signers
format: 2
title: Ownbit 2-of-3 wallet locks its funds if two owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code; owners can move the funds to a new
  wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0xfc5807081f91dbbe008aebd1525b0029242b4663#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 6028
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
  - justification
  - what
- id: required
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: require(vs.length >= required);
  says: at least `required` signatures are needed
  line: 116
  for:
  - evidence-1
  - what
- id: init-once
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: require(owners.length == 0, "Already initialized");
  says: initialize sets owners and threshold and refuses once owners exist
  lines:
  - 47
  - 58
  for:
  - what
- id: const-impl
  source: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: this address runs the Ownbit implementation
  for:
  - notes
- id: owners
  call: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  fn: getOwners()(address[])
  is:
  - '0x93d206eb1185113f57e4cacdf0cb0b3cd850b048'
  - '0x8720086c03b52f6a745bb7856da0f31bbc5a1e8b'
  - '0x1ac1a381f1f643682678880b9d33ff7fabfecb48'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
- id: required-call
  call: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - what
- id: code1
  code: '0x93d206eb1185113f57e4cacdf0cb0b3cd850b048'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: code2
  code: '0x8720086c03b52f6a745bb7856da0f31bbc5a1e8b'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: code3
  code: '0x1ac1a381f1f643682678880b9d33ff7fabfecb48'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: no-add
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: addOwner(address)
  absent: true
  says: there is no addOwner function
  for:
  - what
- id: no-remove
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: removeOwner(address)
  absent: true
  says: there is no removeOwner function
  for:
  - what
- id: no-replace
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: replaceOwner(address,address)
  absent: true
  says: there is no replaceOwner function
  for:
  - what
- id: no-change
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: changeRequirement(uint256)
  absent: true
  says: there is no changeRequirement function
  for:
  - what
- id: nonce-now
  call: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  fn: getSpendNonce()(uint256)
  is: 164
  says: the wallet has made 164 spends
  for:
  - notes
- id: nonce-90d
  call: '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  fn: getSpendNonce()(uint256)
  is: 162
  at: 25790999
  says: it had made 162 spends about 90 days before, so two spends since
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc5807081f91dbbe008aebd1525b0029242b4663'
  is: 5885419000
  says: the wallet holds 5,885.419 USDT
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: ecrecover at line 121 with fixed owners (132-135), no owner-management or ERC-1271/direct spend path; PQ-17 fits a wallet signer set."
  claims: "25fb429ca4474be486734fff9f3f2b6d1632005f19baaeb1e3355b75caf56745"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners; owners and threshold are fixed at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [The wallet](https://etherscan.io/address/0xfc5807081f91dbbe008aebd1525b0029242b4663#readProxyContract) has three owners, none with code, and holds 5,885.419 USDT.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5). In the implementation, initialize (47-58) refuses once owners exist; spend validates at least `required` signatures, each recovered with ecrecover (line 121), and every recovered address must be an owner (132-135). Under EIP-8151 ecrecover returns nothing for an owner with real code, so two such owners drop the wallet below its threshold of 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: none in the validation lines 112-144.
- Ruled out: a function replacing owners or threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent.
- Ruled out: an upgrade: the implementation is a constant.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas.
- Ruled out: the parent card's USDT balance and owners differ: this wallet has its own three owners, none the parent's.
- Ruled out: idle: the wallet made two spends in the 90 days to the block (nonce 162 to 164).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
