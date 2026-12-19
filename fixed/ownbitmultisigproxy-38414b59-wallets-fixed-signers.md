---
id: ownbitmultisigproxy-38414b59-wallets-fixed-signers
format: 2
title: Ownbit 2-of-4 wallet locks its funds if three owners move to real code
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
  address: '0x38414b59d9e3d5336c82b005661233a958edcb7d'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x38414b59d9e3d5336c82b005661233a958edcb7d#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 12989
  basis: held
activity: {}
impact: funds-locked
action: Move this wallet's funds to a new wallet before a third of its four owners moves its account to real code.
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
  says: every recovered address must be an owner, or the signatures are refused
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
  says: at least `required` signatures are needed
  line: 116
  for:
  - evidence-1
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
  source: '0x38414b59d9e3d5336c82b005661233a958edcb7d'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x38414b59d9e3d5336c82b005661233a958edcb7d'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: this address runs the OwnbitMultiSigImplementation code
  for:
  - notes
- id: owners
  call: '0x38414b59d9e3d5336c82b005661233a958edcb7d'
  fn: getOwners()(address[])
  is:
  - '0xa8a8a22198fc66d9d4d7390b680b5166c03b32fe'
  - '0x8dee9221c415c14c847598e0fc902c27a47a3051'
  - '0x579955bbd38cea2dca5a51e473be1ffa9575cd6b'
  - '0x0fd65ba92ab76b8af9d399b03532799c447d8909'
  says: the wallet has four owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: required-call
  call: '0x38414b59d9e3d5336c82b005661233a958edcb7d'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - justification
  - what
- id: code1
  code: '0xa8a8a22198fc66d9d4d7390b680b5166c03b32fe'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - what
- id: code2
  code: '0x8dee9221c415c14c847598e0fc902c27a47a3051'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - what
- id: code3
  code: '0x579955bbd38cea2dca5a51e473be1ffa9575cd6b'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - what
- id: code4
  code: '0x0fd65ba92ab76b8af9d399b03532799c447d8909'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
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
  - action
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
  - '0x38414b59d9e3d5336c82b005661233a958edcb7d'
  is: 12996244603
  says: the wallet holds 12,996.24 USDT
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
  note: "tools/verify_card.py, another model, from --prepare: spend is the only value path and needs ecrecover owner signatures (impl lines 99-135); owners/threshold are init-once with no replace function, so PQ-17 fixed signer set fits."
  claims: "c8444e82b25c84b434afd3e40348f87a600ee7f61f153e1611365292ed45ebb4"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its four owners; owners and threshold are set once, at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so three such owners lock it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two of them.
- [The wallet](https://etherscan.io/address/0x38414b59d9e3d5336c82b005661233a958edcb7d#readProxyContract) holds 12,996.24 USDT and has four owners; none has code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. initialize (lines 47-58) refuses once owners exist and is the only writer of owners and required. spend calls _validSignature: at least `required` (2) signatures, each recovered with ecrecover (line 121), each recovered address must be an owner. No ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an owner with real code, so with three of four owners gone fewer than two valid signatures remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner, changeRequirement are absent.
- Ruled out: an upgrade: the proxy's implementation is a constant.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: this card is about this address alone: its owners (four, 2-of-4) differ from the family's parent wallet; the other copies are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
