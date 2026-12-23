---
id: ownbitmultisigproxy-21a67c7b-wallets-fixed-signers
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
  address: '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0x21a67c7b85208b8ff11e8afde57ce38667ede81d#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 1127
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
- id: spendcall
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  has: '(bool sent, bytes memory _ret) = destination.call{value: value}(data);'
  says: a spend signed by enough owners can send any value or token call to any other address
  lines:
  - 99
  - 108
  for:
  - action
  - justification
- id: const-impl
  source: '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - notes
- id: impl-call
  call: '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: the proxy runs the OwnbitMultiSigImplementation code
  for:
  - notes
- id: owners
  call: '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  fn: getOwners()(address[])
  is:
  - '0xcdb4d8e9fc80d4dfbb8b4a47cd9279a4c9ad6c49'
  - '0x0fd65ba92ab76b8af9d399b03532799c447d8909'
  - '0x8dee9221c415c14c847598e0fc902c27a47a3051'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - what
- id: required-call
  call: '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: 211642343952207299
  says: the wallet holds about 0.21 ETH
  args:
  - '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  is: 362707458
  says: the wallet holds 362.71 USDT
  args:
  - '0x21a67c7b85208b8ff11e8afde57ce38667ede81d'
  for:
  - evidence-3
- id: code1
  code: '0xcdb4d8e9fc80d4dfbb8b4a47cd9279a4c9ad6c49'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: code2
  code: '0x0fd65ba92ab76b8af9d399b03532799c447d8909'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: code3
  code: '0x8dee9221c415c14c847598e0fc902c27a47a3051'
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
- id: no-1271
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: spend recovers owners with ecrecover (impl line 121), owners fixed by initialize-once, no add/remove/replace or ERC-1271 path; brief checks all ok"
  claims: "fad106b857b09f7c46b8ede43ff284c91d522e2226d5084b3e65fb0611edf117"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three owners lose; anyone, an owner included, sends spend (OwnbitMultiSigImplementation.sol:99, no caller check) after calling the signing owners' wallets, which vouch for the signatures _validSignature recovers (line 121); the payout is a full-gas call to the signed destination (line 104), and the proxy's implementation is a constant (OwnbitMultiSigProxy.sol:5)."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners; owners and threshold are fixed at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two.
- [The wallet](https://etherscan.io/address/0x21a67c7b85208b8ff11e8afde57ce38667ede81d#readProxyContract) has three owners, none with real code.
- [The wallet](https://etherscan.io/address/0x21a67c7b85208b8ff11e8afde57ce38667ede81d) holds about 0.21 ETH and 362 USDT.

## Reviewer notes

### Mechanism

The proxy's implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. initialize (lines 47-58) refuses once owners are set and is the only writer of owners and threshold. spend (99-108) calls _validSignature: at least `required` signatures, each recovered with ecrecover (line 121), every recovered address a distinct owner. Under EIP-8151 an owner with real code recovers nothing; no ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an owner or threshold setter: addOwner, removeOwner, replaceOwner, changeRequirement are absent and initialize refuses once owners exist.
- Ruled out: a direct path for an owner as caller: no function authorises by msg.sender.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: this card does not speak for the other copies of this proxy; each has its own owners and threshold.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
