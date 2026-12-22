---
id: contract-a5987653-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if its fixed validator takes real code
status: candidate
severity: INFORMATIONAL
justification: One validator is fixed in the clone with threshold 1; if its account takes real code, message delivery
  stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  code: bytecode
  code_url: https://etherscan.io/address/0xa598765309cb7b463b287f92aa6ee89e0e6781aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new ISM and repoint whatever uses this one before the validator takes real code.
evidence_level: bytecode
checks:
- id: code-stub
  code: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  is: contract
  bytes: 214
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  is: contract
  bytes: 3346
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  has: 730563e85803c0fafee1e9890c058aeb903bfcc417
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  has: 00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022813ac6784460ab632dc500aaf84764c298a8060000000000000000000000000000000000000000000000000000000000000080
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x22813ac6784460ab632dc500aaf84764c298a806'
  - 1
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x0563e85803c0fafee1e9890c058aeb903bfcc417'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  fn: verify(bytes,bytes)(bool)
  args:
  - 0x
  - 0x
  reverts: true
  says: verify rejects empty metadata and message
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa598765309cb7b463b287f92aa6ee89e0e6781aa'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0x22813ac6784460ab632dc500aaf84764c298a806'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5987653, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane message-id multisig ISM clone 0xa598765309cb7b463b287f92aa6ee89e0e6781aa: one
    validator 0x22813ac6 with threshold 1 are fixed in the clone''s code tail and returned by validatorsAndThreshold;
    moduleType is 5. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo
    or ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM
    holds 0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot
    make validators whose accounts take real code vouch. Impact liveness: with 1 validators unable to sign, delivery
    stops. Refuter r-a5987653 agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm one validator 0x22813ac6 with threshold 1 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "3e1c905cadae84bc8b583bd94d976e22387d92771927bd7b1e7940ddcf15fad0"
related: []
---

## What happens

This Hyperlane message-id ISM passes a message only when a signature recovers to its one fixed validator 0x22813ac6, threshold 1, fixed in its code. If that validator takes real code, ecrecover returns nothing and delivery stops; a relayer sends and cannot make the validator vouch.

## Evidence

- [The clone](https://etherscan.io/address/0xa598765309cb7b463b287f92aa6ee89e0e6781aa#code) embeds implementation 0x0563e858 and a tail that returns validator 0x22813ac6 with threshold 1.
- [The implementation](https://etherscan.io/address/0x0563e85803c0fafee1e9890c058aeb903bfcc417#code) calls ecrecover and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.

## Reviewer notes

### Mechanism

The 214-byte code at 0xa598765309cb7b463b287f92aa6ee89e0e6781aa is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x0563e85803c0fafee1e9890c058aeb903bfcc417 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 1 validators and threshold 1, and moduleType() is 5. The implementation (3346 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and verify recovers with ecrecover.
- Ruled out: A validator setter or upgrade: no owner, setValidators or upgradeTo selector exists in the implementation, and the clone has no owner call.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: Locked funds: the ISM holds no ETH or priced tokens and only verifies messages.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
