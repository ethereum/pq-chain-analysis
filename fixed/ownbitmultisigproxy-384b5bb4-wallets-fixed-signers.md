---
id: ownbitmultisigproxy-384b5bb4-wallets-fixed-signers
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
  address: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x384b5bb44bf640299c4636e8ab352213c10e34f3#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 66002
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
  says: at least required signatures are needed
  for:
  - evidence-1
- id: init-once
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 47
  - 58
  has: require(owners.length == 0, "Already initialized");
  says: initialize sets owners and threshold and refuses once owners exist
  for:
  - what
- id: const-impl
  source: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: this address runs the Ownbit implementation
  for:
  - what
- id: owners
  call: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  fn: getOwners()(address[])
  is:
  - '0x8b50bea8371647736101f2a9340a9965ecd96eb1'
  - '0xcdb4d8e9fc80d4dfbb8b4a47cd9279a4c9ad6c49'
  - '0x0fd65ba92ab76b8af9d399b03532799c447d8909'
  says: the wallet has three owners
  for:
  - action
  - evidence-3
  - what
- id: required-call
  call: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - what
- id: nonce-before
  call: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  fn: getSpendNonce()(uint256)
  at: 25780000
  is: 126
  says: the wallet had made 126 spends at block 25,780,000
  for:
  - what
- id: nonce-now
  call: '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  fn: getSpendNonce()(uint256)
  is: 157
  says: it had made 157 spends at the pinned block, so it spent in the 90 days before
  for:
  - what
- id: spendcall
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 99
  - 108
  has: '(bool sent, bytes memory _ret) = destination.call{value: value}(data);'
  says: a spend signed by enough owners can send any value or token call to any address
  for:
  - action
  - justification
- id: code1
  code: '0x8b50bea8371647736101f2a9340a9965ecd96eb1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-3
  - what
- id: code2
  code: '0xcdb4d8e9fc80d4dfbb8b4a47cd9279a4c9ad6c49'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-3
  - what
- id: code3
  code: '0x0fd65ba92ab76b8af9d399b03532799c447d8909'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-3
  - what
- id: no-add
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: addOwner(address)
  absent: true
  says: the implementation has no addOwner function
  for:
  - what
- id: no-remove
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: removeOwner(address)
  absent: true
  says: the implementation has no removeOwner function
  for:
  - what
- id: no-replace
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: replaceOwner(address,address)
  absent: true
  says: the implementation has no replaceOwner function
  for:
  - what
- id: no-change
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: changeRequirement(uint256)
  absent: true
  says: the implementation has no changeRequirement function
  for:
  - what
- id: no-1271
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no isValidSignature function
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  is: 58270813892
  says: the wallet holds 58,270.81 USDT
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x384b5bb44bf640299c4636e8ab352213c10e34f3'
  is: 7737946301
  says: the wallet holds 7,737.95 USDC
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
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at line 121 checks isOwner, required=2, owners fixed (no add/remove/replace, no ERC-1271, constant implementation), so two owners with real code lock it."
  claims: "8e5170ff9b513e1fca952d9a7b2b0aea7bc853334a418b5e6ee68f237cc01cce"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet spends only with ECDSA signatures from two of its three owners, fixed at deployment. An owner whose account takes real code stops counting, so two such owners lock it; an EIP-7702 delegation still counts. It spent in the last 90 days.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two.
- [The wallet](https://etherscan.io/address/0x384b5bb44bf640299c4636e8ab352213c10e34f3#readProxyContract) holds 58,270.81 USDT and 7,737.95 USDC.
- [The wallet](https://etherscan.io/address/0x384b5bb44bf640299c4636e8ab352213c10e34f3#readProxyContract) has three owners; none has real code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. initialize (lines 47-58) refuses once owners are set and is the only writer of owners and threshold. spend (99-108) calls _validSignature: at least `required` signatures, each recovered with ecrecover (line 121), and every recovered address must be an owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so two such owners leave fewer than two valid signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent.
- Ruled out: an upgrade: the implementation is a constant.
- Ruled out: a fixed gas amount: the Solidity ecrecover forwards all gas.
- Ruled out: that this card speaks for other copies: their owners and thresholds are their own; the parent card is another address.
- Ruled out: breaking under the change alone: not shown here; no replay of this address was run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
