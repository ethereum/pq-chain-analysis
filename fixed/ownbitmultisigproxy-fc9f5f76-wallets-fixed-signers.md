---
id: ownbitmultisigproxy-fc9f5f76-wallets-fixed-signers
format: 2
title: Ownbit 2-of-3 wallet locks its funds if two owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code, and the owners can move the funds
  to a new wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8'
  name: OwnbitMultiSigProxy
  project: ownbit
  code: verified
  code_url: https://etherscan.io/address/0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 22168
  basis: held
activity: {}
impact: funds-locked
action: Move this wallet's funds to a new wallet before a second of its three owners moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  line: 121
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 132
  - 135
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner, or the signatures are refused
  for:
  - evidence-1
  - what
- id: required
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  line: 116
  has: require(vs.length >= required);
  says: at least `required` signatures are needed
  for:
  - evidence-1
- id: spendcall
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 99
  - 108
  has: '(bool sent, bytes memory _ret) = destination.call{value: value}(data);'
  says: a spend signed by enough owners can send any value or token call to any other address
  for:
  - action
- id: const-impl
  source: '0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - project
- id: owners
  call: '0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8'
  fn: getOwners()(address[])
  is:
  - '0x5e57043d81382e6c8cafc5c4d31f6036c501c7f4'
  - '0x3e2098454f3230bbda054b17024e782e69faa18d'
  - '0xb5562229b273f1ab8cfbc8c03bbea110775e7353'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: required-call
  call: '0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - justification
  - what
- id: code1
  code: '0x5e57043d81382e6c8cafc5c4d31f6036c501c7f4'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0x3e2098454f3230bbda054b17024e782e69faa18d'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
- id: code3
  code: '0xb5562229b273f1ab8cfbc8c03bbea110775e7353'
  is: empty
  says: the third owner has no code
  for:
  - evidence-2
- id: no-add
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: addOwner(address)
  absent: true
  says: there is no addOwner function
  for:
  - action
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
  - action
  - what
- id: no-change
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: changeRequirement(uint256)
  absent: true
  says: there is no changeRequirement function
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8'
  is: 22190030000
  says: the wallet holds 22,190.03 USDT
  for:
  - evidence-2
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: spend (OwnbitMultiSigImplementation.sol:99-125) needs 2 ecrecover owner signatures, no owner-change, 1271 or timed path; owners and USDT balance match."
  claims: "948b404f1f06207f43c68e87010f19c23e779166a20b91cd7a8ec56c451fb095"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners, fixed at deployment. An owner whose account takes real code stops counting, so two such owners lock it. It holds 22,190 USDT.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two.
- [The wallet](https://etherscan.io/address/0xfc9f5f769031ba6c2ef8017359ab90efd7fb47b8#readProxyContract) has three owners, none with code, and holds 22,190 USDT.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5). The implementation's initialize (lines 47-58) refuses once owners exist; spend (99-108) calls _validSignature (112-125): at least `required` signatures, each recovered with ecrecover (line 121), every recovered address must be a distinct owner (128-144). Owner-changing functions are absent, so the owner set is fixed. Same code hash as the parent card's wallet; this address has its own owners, balance and spend count.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function replacing owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent.
- Ruled out: an upgrade: the proxy's implementation is a constant.
- Ruled out: a fixed gas amount for ecrecover: the builtin forwards all gas (line 121).
- Ruled out: that this card speaks for the parent's wallet: its owners, balance and spend nonce differ here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
