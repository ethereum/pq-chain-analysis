---
id: ownbitmultisigproxy-c064bfd7-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks its funds if an owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves its account to real code, and the owners can move the funds
  to a new wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0xc064bfd7b3c4a6101f7563f7afc572d0a7449820#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 7988
  basis: held
activity: {}
impact: funds-locked
action: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.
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
  says: initialize sets owners and threshold and refuses once owners exist
  for:
  - what
- id: const-impl
  source: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: this wallet runs the OwnbitMultiSigImplementation code
  for:
  - what
- id: owners
  call: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  fn: getOwners()(address[])
  is:
  - '0xdb4dea9b3c84d6ac455c7da89fcbaa676b17bd0f'
  - '0xf15f85141bc096622a77e17a207f70b42d602a24'
  says: the wallet has two owners
  for:
  - action
  - justification
  - what
- id: required-call
  call: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - justification
  - what
- id: spendnonce
  call: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  fn: getSpendNonce()(uint256)
  is: 2
  says: the wallet has made 2 spends
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  is: 3436406525790184500
  says: the wallet holds 3.44 ETH
  for:
  - evidence-2
- id: code1
  code: '0xdb4dea9b3c84d6ac455c7da89fcbaa676b17bd0f'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0xf15f85141bc096622a77e17a207f70b42d602a24'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
- id: spend-tx
  tx: '0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff'
  to: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  ok: true
  says: a spend was sent to this wallet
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
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at Implementation.sol:121 with isOwner check, 2 fixed owners, no owner-change or ERC-1271 path (selectors absent); brief checks all ok."
  claims: "9943e4a35a62813c2965f3784bea186ea7b2c60894bb6b395907e741905ffaa9"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners, fixed at deployment. An owner whose account takes real code stops counting, so one such owner locks it; an EIP-7702 delegation still counts.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two of them.
- [A spend](https://etherscan.io/tx/0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff) ran on this wallet; it has made 2 spends and holds 3.44 ETH, and neither owner has code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), set at the first call of its constructor. In the implementation, initialize (47-58) refuses once owners exist and is the only writer of owners and required. spend (99-108) sends a call to any destination after _validSignature (112-125): at least `required` signatures, each recovered with ecrecover (line 121), and every recovered address must be an owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so with 2 of 2 required one such owner leaves the wallet unable to spend.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _validSignature has none and the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent; initialize refuses once owners exist.
- Ruled out: an upgrade: the implementation is a constant of the proxy.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: this wallet's owners and threshold differ from the parent card's wallet (3 owners, 2 required); only the code is shared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
