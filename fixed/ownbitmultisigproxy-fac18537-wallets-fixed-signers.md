---
id: ownbitmultisigproxy-fac18537-wallets-fixed-signers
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
  address: '0xfac18537eb3edaba15e81ce545fccd5138a02c15'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0xfac18537eb3edaba15e81ce545fccd5138a02c15#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 60944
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
  says: every recovered address must be an owner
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
  - justification
  - what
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
- id: const-impl
  source: '0xfac18537eb3edaba15e81ce545fccd5138a02c15'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: owners
  call: '0xfac18537eb3edaba15e81ce545fccd5138a02c15'
  fn: getOwners()(address[])
  is:
  - '0x65a584977cd8d4f9e6ae7ab41e228eb272aa6961'
  - '0x4d13885cba7e4b8187893e42045699849dd4d090'
  - '0xa1b968f5e4ab9fc17d0826c4e1ccb4c296844631'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - what
- id: req-call
  call: '0xfac18537eb3edaba15e81ce545fccd5138a02c15'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - what
- id: nonce-now
  call: '0xfac18537eb3edaba15e81ce545fccd5138a02c15'
  fn: getSpendNonce()(uint256)
  is: 1
  says: the wallet has made one spend
  for:
  - what
- id: code1
  code: '0x65a584977cd8d4f9e6ae7ab41e228eb272aa6961'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0x4d13885cba7e4b8187893e42045699849dd4d090'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
- id: code3
  code: '0xa1b968f5e4ab9fc17d0826c4e1ccb4c296844631'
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
  - '0xfac18537eb3edaba15e81ce545fccd5138a02c15'
  is: 61004850000
  says: the wallet holds 61,004.85 USDT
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
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3 owners, spend needs 2 ecrecover signatures from owners (impl lines 116-135); no setter, no ERC-1271 or direct path; PQ-17 notice fits."
  claims: "a8e81e19552a0a91bf25d31600e258bb3a83548317ebe762e06e23044bcf6d0d"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners, fixed at deployment. An owner whose account takes real code stops counting; an EIP-7702 delegation still counts. It holds USDT and has made one spend.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two.
- [The wallet](https://etherscan.io/address/0xfac18537eb3edaba15e81ce545fccd5138a02c15#readProxyContract) has three owners, none with code, and holds 61,004.85 USDT.

## Reviewer notes

### Mechanism

The proxy's implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. In the implementation, initialize (lines 47-58) refuses once owners exist; spend verifies via _validSignature: at least `required` signatures, each recovered with ecrecover (line 121), and every recovered address must be an owner (lines 132-135). No owner or threshold setter exists and there is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an owner with real code, so two such owners leave fewer than two valid signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement selectors are absent from the implementation.
- Ruled out: an ERC-1271 path for owners with code: isValidSignature is absent.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: that this card speaks for the family: other copies have their own owners and balances; this card reads only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
