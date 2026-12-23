---
id: ownbitmultisigproxy-f71b3e5b-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks its funds if one owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner moves its account to real code; the owners can move the funds first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 11576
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
  - justification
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
  says: a spend signed by enough owners can send any value or token call to any other address
  for:
  - action
- id: const-impl
  source: '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: the proxy runs the OwnbitMultiSigImplementation code
  for:
  - what
- id: owners
  call: '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  fn: getOwners()(address[])
  is:
  - '0x9176a4a575e44a9fec2d51743e31aa4bff90e1f7'
  - '0xa456ac6534fce6257c69bd301d9a4b81f1f3a534'
  says: the wallet has two owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: required-call
  call: '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - evidence-2
- id: spendnonce
  call: '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  fn: getSpendNonce()(uint256)
  is: 0
  says: the wallet has made no spend
  for:
  - what
- id: code1
  code: '0x9176a4a575e44a9fec2d51743e31aa4bff90e1f7'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0xa456ac6534fce6257c69bd301d9a4b81f1f3a534'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f'
  is: 6414975156628358200
  says: the wallet holds about 6.41 ETH
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Owners are fixed in code (initialize once-only, no add/remove/replace, no isValidSignature); both EOA owners are ecrecover-checked at OwnbitMultiSigImplementation.sol:121,132-135, so PQ-17 fits."
  claims: "5287e95e5c40af8e2a64d33865858279d2e6065db692502e8cc81e2e41a14df1"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners; owners and threshold are fixed at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so one such owner locks it. It has made no spend.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least `required` of them.
- [The wallet](https://etherscan.io/address/0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f#readProxyContract) has two owners, requires both, and neither owner has code.
- [The wallet](https://etherscan.io/address/0xf71b3e5bb29cd7a81e51bd1af8e8ab2693a6b34f) holds about 6.41 ETH.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. initialize (lines 47-58) refuses once owners are set and is the only writer of owners and threshold. spend (99-108) calls _validSignature: at least `required` signatures (2 at the block), each recovered with ecrecover (line 121), and every recovered address must be an owner (132-135). With two owners and a threshold of two, both must sign. Same code as the parent card ownbitmultisigproxy-3e408dfe; this address has its own two owners and holds ETH, not USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: breaks under the change alone: owners have no code at the block.
- Ruled out: other copies: each has its own owners and state and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
