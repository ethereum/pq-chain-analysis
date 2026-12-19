---
id: ownbitmultisigproxy-5481fd7c-wallets-fixed-signers
format: 2
title: Ownbit 2-of-3 wallet locks its funds if two owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code; the owners can move the funds to a
  new wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5481fd7c9b121135f2425c58bc55972621e3e44f'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x5481fd7c9b121135f2425c58bc55972621e3e44f#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 1026579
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
  - what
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
- id: spendcall
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 99
  - 108
  has: '(bool sent, bytes memory _ret) = destination.call{value: value}(data);'
  says: a spend signed by enough owners can send any value or token call
  for:
  - action
  - justification
- id: const-impl
  source: '0x5481fd7c9b121135f2425c58bc55972621e3e44f'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x5481fd7c9b121135f2425c58bc55972621e3e44f'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: the proxy runs the OwnbitMultiSigImplementation code
  for:
  - what
- id: owners
  call: '0x5481fd7c9b121135f2425c58bc55972621e3e44f'
  fn: getOwners()(address[])
  is:
  - '0xdec1bdc46a677abd5e69088395d0a10ff14e3d3c'
  - '0xfc8a380531b42adf2b2b267e93b7ea89b219c9c7'
  - '0xd9358b9c47382a337a72d6814299b0fa784c3e2f'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - what
- id: required-call
  call: '0x5481fd7c9b121135f2425c58bc55972621e3e44f'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-2
  - what
- id: code1
  code: '0xdec1bdc46a677abd5e69088395d0a10ff14e3d3c'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
  - what
- id: code2
  code: '0xfc8a380531b42adf2b2b267e93b7ea89b219c9c7'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
  - what
- id: code3
  code: '0xd9358b9c47382a337a72d6814299b0fa784c3e2f'
  is: empty
  says: the third owner has no code
  for:
  - evidence-2
  - what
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
- id: no-1271
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5481fd7c9b121135f2425c58bc55972621e3e44f'
  is: 1027598001998
  says: the wallet holds 1,027,598.00 USDT
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at line 121 plus isOwner gate and fixed 2-of-3 owners with no mutators or ERC-1271 settle the PQ-17 wallet-owner claim; no duplicate."
  claims: "6b08d6490279137f4c6f49b2ea8984053e7cebb94d96a9bf5011a2d22783872f"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: An owner or relayer can call two distinct owners' wallets to vouch for their signatures before calling spend through the proxy in the same transaction."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners; owners and threshold are fixed at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [The wallet](https://etherscan.io/address/0x5481fd7c9b121135f2425c58bc55972621e3e44f#readProxyContract) has three owners, none with code, and a threshold of two.
- [The wallet](https://etherscan.io/address/0x5481fd7c9b121135f2425c58bc55972621e3e44f) holds 1,027,598.00 USDT.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. In the implementation, initialize (lines 47-58) refuses once owners exist and is the only writer of owners and required. spend (99-108) calls _validSignature (112-125): at least required signatures, each recovered with ecrecover (line 121), and every recovered address must be an owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so two such owners drop below the threshold of two.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent.
- Ruled out: an upgrade: the proxy's implementation is a constant.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas.
- Ruled out: this card speaking for other copies: each has its own owners and holdings; same implementation as the parent card's wallet, different owners and balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
