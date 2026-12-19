---
id: ownbitmultisigproxy-2ce46775-wallets-fixed-signers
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
  address: '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  name: OwnbitMultiSigProxy
  project: ownbit
  code: verified
  code_url: https://etherscan.io/address/0x2ce46775dbd8818777b2e4a069dfa051401ec211#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 1211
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
  - justification
- id: const-impl
  source: '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant, and the contract is Ownbit's multisig proxy
  for:
  - project
  - what
- id: owners
  call: '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  fn: getOwners()(address[])
  is:
  - '0x5f07b997e767477d325aadc85acfef2e7afc05b6'
  - '0x4e1dae3810f032839ea0e721900b6a9c53cbbf6c'
  - '0x289c03666ea3eda1c67f7c7b7e96cb2e40930509'
  says: the wallet has three owners
  for:
  - action
  - evidence-2
  - what
- id: required-call
  call: '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-2
  - what
- id: code1
  code: '0x5f07b997e767477d325aadc85acfef2e7afc05b6'
  is: empty
  says: the first owner has no code
  for:
  - evidence-2
- id: code2
  code: '0x4e1dae3810f032839ea0e721900b6a9c53cbbf6c'
  is: empty
  says: the second owner has no code
  for:
  - evidence-2
- id: code3
  code: '0x289c03666ea3eda1c67f7c7b7e96cb2e40930509'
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
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  is: 1211519413
  says: the wallet holds 1,211.52 USDC
  for:
  - evidence-3
  - what
- id: spend-now
  call: '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  fn: getSpendNonce()(uint256)
  is: 45
  says: the wallet has made 45 spends at the block
  for:
  - evidence-3
  - what
- id: spend-before
  call: '0x2ce46775dbd8818777b2e4a069dfa051401ec211'
  fn: getSpendNonce()(uint256)
  at: 25790000
  is: 16
  says: it had made 16 spends 90 days earlier, so it spent in between
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Source lines 116-135 recover owners via ecrecover only; no ERC-1271, timelock or owner-change function exists, owners fixed at deployment and none has code."
  claims: "1430a6693f6d57e6a18f7aa4e781753650d87ed78decfd1f0509f1c7226947d6"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three owners lose; anyone, an owner included, sends spend (OwnbitMultiSigImplementation.sol:99, no caller check) after calling the signing owners' wallets, which vouch for the signatures _validSignature recovers (line 121); the payout is a full-gas call to the signed destination (line 104), and the proxy's implementation is a constant (OwnbitMultiSigProxy.sol:5)."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners, fixed at deployment. An owner whose account takes real code stops counting; an EIP-7702 delegation still counts. It holds USDC and made spends in the last 90 days.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only owners, at least two of them.
- [The wallet](https://etherscan.io/address/0x2ce46775dbd8818777b2e4a069dfa051401ec211#readProxyContract) has three owners, none with code, and requires two signatures.
- [The wallet](https://etherscan.io/address/0x2ce46775dbd8818777b2e4a069dfa051401ec211) holds 1,211.52 USDC and its spend count rose from 16 to 45 over the 90 days to the block.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded. In the implementation, initialize (lines 47-58) refuses once owners are set and is the only writer of owners and threshold. spend (99-108) calls _validSignature (112-125): at least `required` signatures, each recovered with ecrecover (line 121), and every recovered address must be an owner. No ERC-1271 path exists for owners with code. Under EIP-8151 ecrecover returns nothing for an owner with real code, so two such owners leave fewer than two valid signatures and the funds stay locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent; initialize refuses once owners are set.
- Ruled out: an upgrade: the proxy's implementation is a constant.
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: breaking under the change alone: owners have no code today, so nothing fails until two of them migrate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
