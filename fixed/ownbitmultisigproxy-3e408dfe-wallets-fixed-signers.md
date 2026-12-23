---
id: ownbitmultisigproxy-3e408dfe-wallets-fixed-signers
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
  address: '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  name: OwnbitMultiSigProxy
  project: ownbit
  code: verified
  code_url: https://etherscan.io/address/0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754#code
  copies: 158
  family: 66d724c3ffbff87bddd6b5982592e5e8
value:
  usd: 2117136
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-locked
action: Move this wallet's funds to a new wallet before a second of its three owners moves its account to real code.
evidence_level: executed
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
  source: '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  file: OwnbitMultiSigProxy.sol
  line: 5
  has: address public constant implementation = 0x95Ca2f7959f8848795dFB0868C1b0c59Dd4E9330;
  says: the proxy's implementation is a constant
  for:
  - what
- id: impl-call
  call: '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: the proxy runs the OwnbitMultiSigImplementation code
  for:
  - notes
- id: owners
  call: '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  fn: getOwners()(address[])
  is:
  - '0x9cccc4ae8c42ba251c423caed340e18a9e11aefa'
  - '0x92a3fa896452c28b16ad0045d7d0c3ff308cb633'
  - '0x77b123f604f1ecd78700441baed52e90205a0efb'
  says: the wallet has three owners
  for:
  - action
  - evidence-3
  - what
  - whose
- id: required-call
  call: '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: spendnonce
  call: '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  fn: getSpendNonce()(uint256)
  is: 19
  says: the wallet has made 19 spends
  for:
  - notes
- id: code1
  code: '0x9cccc4ae8c42ba251c423caed340e18a9e11aefa'
  is: empty
  says: the first owner has no code
  for:
  - evidence-3
- id: code2
  code: '0x92a3fa896452c28b16ad0045d7d0c3ff308cb633'
  is: empty
  says: the second owner has no code
  for:
  - evidence-3
- id: code3
  code: '0x77b123f604f1ecd78700441baed52e90205a0efb'
  is: empty
  says: the third owner has no code
  for:
  - evidence-3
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
  - notes
- id: replay-tx
  tx: '0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff'
  to: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  ok: true
  says: the replayed spend is a direct call to a copy of this wallet
  for:
  - notes
- id: copy-impl
  call: '0xc064bfd7b3c4a6101f7563f7afc572d0a7449820'
  fn: implementation()(address)
  is: '0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330'
  says: that copy runs the same implementation
  for:
  - notes
- id: replay-code
  replay: '0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff'
  run: eip8151_signer_code
  ok: false
  says: a real spend on a copy of this code reverts under EIP-8151 when the signer has code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff'
  run: eip8151_signer_delegated
  ok: true
  says: the same spend passes when the signer has an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff'
  run: eip8151
  ok: true
  says: the same spend passes under EIP-8151 when nobody migrates
  for:
  - evidence-2
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754'
  is: 2119236388609
  says: the wallet holds 2,119,236.39 USDT
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-3e408dfe, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit multisig proxy (158 copies): 2-of-3, owners and implementation fixed, every spend needs
    the owners'' ECDSA signatures and no owner can approve by calling (PQ-17, not PQ-19). Holds 2,119,236 USDT;
    locks if two owners move to real code. Re-rated HIGH to INFORMATIONAL: a key holder must migrate before anything
    breaks. Refuter agreed with no objection.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: An owner or relayer can call two distinct owners' wallets to vouch for their signatures before calling spend through the proxy in the same transaction."
related: []
---

## What happens

This Ownbit wallet moves funds only with ECDSA signatures from two of its three owners; owners and threshold are set once, at deployment, and anyone may relay a signed spend. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock it.

## Evidence

- [_validSignature](https://etherscan.io/address/0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [A real spend](https://etherscan.io/tx/0xdccaadbf2bf0b91abfcea5ac9695da1cd7a7b6c69fb48d06c875e2ffb1b5c9ff) on a copy of this wallet reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754#readProxyContract) holds 2,119,236.39 USDT and has three owners; none has code.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation is a constant (OwnbitMultiSigProxy.sol line 5), so it cannot be upgraded; its constructor calls initialize once. In the implementation, initialize (lines 47-58) refuses once owners are set (line 48) and is the only writer of isOwner, owners and required. spend (99-108) refuses itself as destination (line 100), so not even a signed call can change owners, then calls _validSignature (112-125): at least `required` signatures (2 at the block), each recovered with ecrecover (line 121), and _distinctOwners (128-144) requires every recovered address to be a distinct owner. No function acts on msg.sender: the real spends are sent by a relayer, not an owner. Under EIP-8151 ecrecover returns nothing for an owner with real code, so _distinctOwners fails; with three owners and two required, two owners with real code lock the wallet for good. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 158 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: _validSignature and _distinctOwners have none (lines 112-144), and the implementation has no isValidSignature selector.
- Ruled out: a function that replaces owners or the threshold: addOwner, removeOwner, replaceOwner and changeRequirement are absent from the implementation; initialize refuses once owners are set (line 48).
- Ruled out: an upgrade: the proxy's implementation is a constant (line 5), and implementation() returns 0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330.
- Ruled out: a direct path for an owner as caller: no function reads msg.sender for authorisation; the replayed spend was sent by 0xaa1cb3b1a9bd431536ab5aee1adb8618121f2baf, not an owner.
- Ruled out: breaks under the change alone: the real spend replayed under EIP-8151 with no migration succeeds (gas 127,132 vs 120,932).
- Ruled out: a fixed gas amount for ecrecover: the Solidity builtin forwards all gas (line 121).
- Ruled out: that this card speaks for every copy: the 157 other addresses running this proxy have their own owners and thresholds; each copy in use is its own row (the replayed spend went to the copy 0xc064bfd7b3c4a6101f7563f7afc572d0a7449820).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
