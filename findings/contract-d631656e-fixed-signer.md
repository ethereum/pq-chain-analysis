---
id: contract-d631656e-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if enough fixed validators take real code
status: candidate
severity: INFORMATIONAL
justification: Three validators are fixed in the clone with threshold 2; two migrations stop message delivery.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  code: bytecode
  code_url: https://etherscan.io/address/0xd631656ee8aa6876d53de929b4522109662aa8f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new ISM and repoint whatever uses this one before enough validators take real code.
evidence_level: bytecode
checks:
- id: code-stub
  code: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  is: contract
  bytes: 278
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  is: contract
  bytes: 4494
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  has: 736c636c05c19c4b74d445480d3086659e00925f40
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  has: 0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d7ad75654abed2cbdf7b887f72ad1277c54abc70000000000000000000000007f505c5e602d52b54bc45a71a443752d40b70329000000000000000000000000bb4b520688e978f4b74c080db2b9c87c41eb3ef200000000000000000000000000000000000000000000000000000000000000c0
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x2d7ad75654abed2cbdf7b887f72ad1277c54abc7'
    - '0x7f505c5e602d52b54bc45a71a443752d40b70329'
    - '0xbb4b520688e978f4b74c080db2b9c87c41eb3ef2'
  - 2
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  fn: moduleType()(uint8)
  is: 4
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x6c636c05c19c4b74d445480d3086659e00925f40'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xd631656ee8aa6876d53de929b4522109662aa8f1'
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
  - '0xd631656ee8aa6876d53de929b4522109662aa8f1'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0x2d7ad75654abed2cbdf7b887f72ad1277c54abc7'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: v2
  code: '0x7f505c5e602d52b54bc45a71a443752d40b70329'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: v3
  code: '0xbb4b520688e978f4b74c080db2b9c87c41eb3ef2'
  is: empty
  says: validator 3 has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d631656e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane merkle-root multisig ISM clone 0xd631656ee8aa6876d53de929b4522109662aa8f1: three
    validators with threshold 2 are fixed in the clone''s code tail and returned by validatorsAndThreshold; moduleType
    is 4. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo or
    ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM holds
    0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot make
    validators whose accounts take real code vouch. Impact liveness: with 2 validators unable to sign, delivery
    stops. Refuter r-d631656e agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm three validators with threshold 2 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "da4eb43fd38102aa7a1a7ffe8229f9454740c24751f7388aa19b8029cd40b18c"
related: []
---

## What happens

This Hyperlane merkle-root ISM passes a message only when ECDSA signatures recover to 2 of its 3 fixed validators. Validators that take real code stop counting; with 2 gone delivery stops, and relayers cannot make them vouch.

## Evidence

- [The clone](https://etherscan.io/address/0xd631656ee8aa6876d53de929b4522109662aa8f1#code) embeds implementation 0x6c636c05 and a tail that returns 3 validators with threshold 2.
- [The implementation](https://etherscan.io/address/0x6c636c05c19c4b74d445480d3086659e00925f40#code) calls ecrecover and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.

## Reviewer notes

### Mechanism

The 278-byte code at 0xd631656ee8aa6876d53de929b4522109662aa8f1 is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x6c636c05c19c4b74d445480d3086659e00925f40 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 3 validators and threshold 2, and moduleType() is 4. The implementation (4494 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and verify recovers with ecrecover.
- Ruled out: A validator setter or upgrade: no owner, setValidators or upgradeTo selector exists in the implementation, and the clone has no owner call.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: Locked funds: the ISM holds no ETH or priced tokens and only verifies messages.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
