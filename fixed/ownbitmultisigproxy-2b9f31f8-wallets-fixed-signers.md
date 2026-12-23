---
id: ownbitmultisigproxy-2b9f31f8-wallets-fixed-signers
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
  address: '0x2b9f31f8d148621e601bfc840f2a65d991889709'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x2b9f31f8d148621e601bfc840f2a65d991889709#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 453131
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
- id: init-once
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 47
  - 58
  has: require(owners.length == 0, "Already initialized");
  says: initialize refuses once owners exist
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
- id: const-impl
  source: '0x2b9f31f8d148621e601bfc840f2a65d991889709'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: owners
  call: '0x2b9f31f8d148621e601bfc840f2a65d991889709'
  fn: getOwners()(address[])
  is:
  - '0xa358cac2fcc21884311617127bc369615350fde8'
  - '0x9abf860e00603d4e8f76f51d9683c3328675ae3a'
  - '0xed9407ae3b4d9578c1b11da0b2a9895bdee55d8e'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - what
- id: required-call
  call: '0x2b9f31f8d148621e601bfc840f2a65d991889709'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - what
- id: code1
  code: '0xa358cac2fcc21884311617127bc369615350fde8'
  is: empty
  says: owner one has no code
  for:
  - evidence-2
- id: code2
  code: '0x9abf860e00603d4e8f76f51d9683c3328675ae3a'
  is: empty
  says: owner two has no code
  for:
  - evidence-2
- id: code3
  code: '0xed9407ae3b4d9578c1b11da0b2a9895bdee55d8e'
  is: empty
  says: owner three has no code
  for:
  - evidence-2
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
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b9f31f8d148621e601bfc840f2a65d991889709'
  is: 453246121900
  says: the wallet holds 453,246.12 USDC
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
  note: "tools/verify_card.py, another model, from --prepare: OwnbitMultiSigImplementation.sol:121 ecrecover vs fixed owners; no owner-change function, constant implementation, no ERC-1271, no timed exit; fits PQ-17."
  claims: "e07720f9ca5992a248ea8e972edb0f5ce7b2de844c14989e93b87c1e63660019"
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
- [The wallet](https://etherscan.io/address/0x2b9f31f8d148621e601bfc840f2a65d991889709#readProxyContract) holds 453,246.12 USDC and has three owners; none has code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded; the same implementation as the filed card 0x3e408dfe.... initialize (lines 47-58) refuses once owners exist. spend (99-108) calls _validSignature (112-125): at least `required` ecrecover signatures (line 121), each recovered address must be a distinct owner. No owner-management function exists. Under EIP-8151 ecrecover returns nothing for an owner with real code, so with two such owners no spend passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner, changeRequirement are absent; initialize refuses once owners exist.
- Ruled out: an upgrade: the implementation is a constant of the proxy.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: that this card speaks for the parent: owners, threshold, holdings and spend count (1 here) are this address's own; the parent holds USDT, this one USDC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
