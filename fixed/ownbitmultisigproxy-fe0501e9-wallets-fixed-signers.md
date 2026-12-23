---
id: ownbitmultisigproxy-fe0501e9-wallets-fixed-signers
format: 2
title: Ownbit 2-of-4 wallet locks its funds if three owners move to real code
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
  address: '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  name: OwnbitMultiSigProxy
  code: verified
  code_url: https://etherscan.io/address/0xfe0501e9006d66904e3a679f329a335683bc5f95#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 18889
  basis: held
activity: {}
impact: funds-locked
action: Move this wallet's funds to a new wallet before a third of its four owners moves its account to real code.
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
  - justification
  - what
- id: required
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  line: 116
  has: require(vs.length >= required);
  says: at least required signatures are needed
  for:
  - action
  - evidence-1
  - what
- id: spendcall
  source: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 99
  - 108
  has: '(bool sent, bytes memory _ret) = destination.call{value: value}(data);'
  says: a signed spend can send value or a call anywhere
  for:
  - action
- id: const-impl
  source: '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the implementation is a constant
  for:
  - what
- id: owners
  call: '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  fn: getOwners()(address[])
  is:
  - '0xa8c4f1aec53e4e33a0175cbd380791e9cdeb0184'
  - '0x2e791cb9100e57eda27a543730652be73a30e2d1'
  - '0x1b74a783b2c0c0475e1001ab29fc994427f5441e'
  - '0x0308c1ca40cf8d1736a4b2d1d6a5a022e70923cc'
  says: the wallet has four owners
  for:
  - action
  - evidence-2
  - what
- id: required-call
  call: '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  fn: getRequired()(uint256)
  is: 2
  says: two signatures are required
  for:
  - notes
- id: code1
  code: '0xa8c4f1aec53e4e33a0175cbd380791e9cdeb0184'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: code2
  code: '0x2e791cb9100e57eda27a543730652be73a30e2d1'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: code3
  code: '0x1b74a783b2c0c0475e1001ab29fc994427f5441e'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: code4
  code: '0x0308c1ca40cf8d1736a4b2d1d6a5a022e70923cc'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: no-add
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: addOwner(address)
  absent: true
  says: no addOwner
  for:
  - what
- id: no-remove
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner
  for:
  - what
- id: no-replace
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: replaceOwner(address,address)
  absent: true
  says: no replaceOwner
  for:
  - what
- id: no-change
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: changeRequirement(uint256)
  absent: true
  says: no changeRequirement
  for:
  - what
- id: no-1271
  selector: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function
  for:
  - notes
- id: nonce-now
  call: '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  fn: getSpendNonce()(uint256)
  is: 2
  says: two spends made
  for:
  - notes
- id: nonce-old
  call: '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  fn: getSpendNonce()(uint256)
  at: 26000000
  is: 0
  says: no spend by block 26,000,000
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe0501e9006d66904e3a679f329a335683bc5f95'
  is: 18828753991
  says: the wallet holds 18,828.75 USDC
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
  note: "tools/verify_card.py, another model, from --prepare: spend (OwnbitMultiSigImplementation.sol:99) accepts only ecrecover'd owners (121,132-135) with no owner-change, ERC-1271 or direct path; the checks match PQ-17."
  claims: "e8b980dfcb225c615a2fab7b63ccdbca28cdb11abbb5da5ad1cb3799e9346df3"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This Ownbit wallet spends only with ECDSA signatures from two of its four owners. Owners cannot be changed. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so three such owners lock it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two of them.
- [The wallet](https://etherscan.io/address/0xfe0501e9006d66904e3a679f329a335683bc5f95#readProxyContract) has four owners, none with code, and holds 18,828 USDC.

## Reviewer notes

### Mechanism

The proxy's implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. The implementation recovers each signature with ecrecover (line 121), requires every recovered address to be a distinct owner (lines 132-135) and at least 'required' signatures (line 116). Under EIP-8151 ecrecover returns nothing for an owner with real code. With 4 owners and 2 required, three owners moving to real code leaves fewer than 2 valid signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: An ERC-1271 path: the implementation has no isValidSignature selector.
- Ruled out: A function that replaces owners or the threshold or upgrades: none exists and the implementation is a constant.
- Ruled out: Breaks under the change alone: no, owners must migrate first.
- Ruled out: A fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: Other copies of this code (158) have their own owners; this card speaks only for this address.
- Ruled out: The wallet is in use: its spend nonce is 2 at the block and 0 at block 26,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
