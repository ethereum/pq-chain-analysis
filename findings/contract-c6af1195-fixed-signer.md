---
id: contract-c6af1195-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if enough fixed validators take real code
status: candidate
severity: INFORMATIONAL
justification: Seven validators are fixed in the clone with threshold 4; four migrations stop message delivery.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20#code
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
  code: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  is: contract
  bytes: 406
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  is: contract
  bytes: 3425
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  has: 736580bd05a5eb816440020a42c97eff49cd54f982
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  has: 000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000007000000000000000000000000268c371c56d806cf9705dd806ba0f995d4e549990000000000000000000000002c5837df8bdd96acc01fa5d787996a2bec6f9a080000000000000000000000004c628300aff35103e094aac686db47fb1386135c0000000000000000000000008be84b0d7566e0fcc668925da3e516b75caff0e1000000000000000000000000acd8a29b5ac6a20816f1c3cbbbc08faec18b8512000000000000000000000000b1dcc7b7d9a3b9a51132f1b30bc8456e64019da1000000000000000000000000f79ea6dcc3ed7c213b35d140afd9bd91ac24100b0000000000000000000000000000000000000000000000000000000000000140
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x268c371c56d806cf9705dd806ba0f995d4e54999'
    - '0x2c5837df8bdd96acc01fa5d787996a2bec6f9a08'
    - '0x4c628300aff35103e094aac686db47fb1386135c'
    - '0x8be84b0d7566e0fcc668925da3e516b75caff0e1'
    - '0xacd8a29b5ac6a20816f1c3cbbbc08faec18b8512'
    - '0xb1dcc7b7d9a3b9a51132f1b30bc8456e64019da1'
    - '0xf79ea6dcc3ed7c213b35d140afd9bd91ac24100b'
  - 4
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  has: 60015afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x6580bd05a5eb816440020a42c97eff49cd54f982'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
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
  - '0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0x268c371c56d806cf9705dd806ba0f995d4e54999'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: v2
  code: '0x2c5837df8bdd96acc01fa5d787996a2bec6f9a08'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: v3
  code: '0x4c628300aff35103e094aac686db47fb1386135c'
  is: empty
  says: validator 3 has no code at the block
  for:
  - notes
- id: v4
  code: '0x8be84b0d7566e0fcc668925da3e516b75caff0e1'
  is: empty
  says: validator 4 has no code at the block
  for:
  - notes
- id: v5
  code: '0xacd8a29b5ac6a20816f1c3cbbbc08faec18b8512'
  is: empty
  says: validator 5 has no code at the block
  for:
  - notes
- id: v6
  code: '0xb1dcc7b7d9a3b9a51132f1b30bc8456e64019da1'
  is: empty
  says: validator 6 has no code at the block
  for:
  - notes
- id: v7
  code: '0xf79ea6dcc3ed7c213b35d140afd9bd91ac24100b'
  is: empty
  says: validator 7 has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6af1195, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane message-id multisig ISM clone 0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20: seven
    validators with threshold 4 are fixed in the clone''s code tail and returned by validatorsAndThreshold; moduleType
    is 5. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo or
    ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM holds
    0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot make
    validators whose accounts take real code vouch. Impact liveness: with 4 validators unable to sign, delivery
    stops. Refuter r-c6af1195 agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm seven validators with threshold 4 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "37ae358f29cfcec1e1882cefcd594534250feb92234c0e1f4a912d97de305a0e"
related: []
---

## What happens

This Hyperlane message-id ISM passes a message only when ECDSA signatures recover to 4 of its 7 fixed validators. Validators that take real code stop counting; with 4 gone delivery stops, and relayers cannot make them vouch.

## Evidence

- [The clone](https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20#code) embeds implementation 0x6580bd05 and a tail that returns 7 validators with threshold 4.
- [The implementation](https://etherscan.io/address/0x6580bd05a5eb816440020a42c97eff49cd54f982#code) calls ecrecover and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.

## Reviewer notes

### Mechanism

The 406-byte code at 0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20 is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x6580bd05a5eb816440020a42c97eff49cd54f982 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 7 validators and threshold 4, and moduleType() is 5. The implementation (3425 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and verify recovers with ecrecover.
- Ruled out: A validator setter or upgrade: no owner, setValidators or upgradeTo selector exists in the implementation, and the clone has no owner call.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: Locked funds: the ISM holds no ETH or priced tokens and only verifies messages.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
