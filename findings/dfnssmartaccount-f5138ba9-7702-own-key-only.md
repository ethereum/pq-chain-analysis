---
id: dfnssmartaccount-f5138ba9-7702-own-key-only
format: 2
title: Delegated account logic checks signatures against its own address
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: an account given this delegation accepts a call signed by its own key.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5138ba9777a42f76437ecd5f3cdb96decd72b4e'
  name: DfnsSmartAccount
  code: verified
  code_url: https://etherscan.io/address/0xf5138ba9777a42f76437ecd5f3cdb96decd72b4e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before the account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xf5138ba9777a42f76437ecd5f3cdb96decd72b4e'
  file: src/DfnsSmartAccount.sol
  line: 14
  has: contract DfnsSmartAccount is
  says: the contract's name
  for:
  - name
- id: entry
  source: '0xf5138ba9777a42f76437ecd5f3cdb96decd72b4e'
  file: src/DfnsSmartAccount.sol
  line: 38
  has: function handleOps(bytes memory userOps, uint256 r, uint256 vs) public payable {
  says: the signed entry
  for:
  - what
- id: recover
  source: '0xf5138ba9777a42f76437ecd5f3cdb96decd72b4e'
  file: src/DfnsSmartAccount.sol
  line: 48
  has: require(address(this) == digest.recover(bytes32(r), bytes32(vs)), InvalidSignature());
  says: the recovered signer must equal the account itself
  for:
  - action
  - evidence-1
  - what
- id: accept
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100f5138ba9777a42f76437ecd5f3cdb96decd72b4e'
  says: an account given the delegation accepts a call signed by its own key
  data: '0x74fa412100000000000000000000000000000000000000000000000000000000000000608f7d609dfe8f82fccbee1067a1a77adc9f76e958917f8e820023954d0af7c7d863be12780101198f171629845e11eea99876f3446502bbabac424ffa48ad6ca80000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  for:
  - action
  - justification
  - what
- id: reject
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef0100f5138ba9777a42f76437ecd5f3cdb96decd72b4e'
  says: the same call signed by one other key reverts
  reverts_with: '0x8baa579f'
  data: '0x74fa4121000000000000000000000000000000000000000000000000000000000000006072723cb62cce3c8c5470b622ac477f5a20f2e75cda3317571cbc46b7bc9df780c1502459d9faa0b7e91e5ca3129c4844cbbab3c9d18880a2d6687686999b66df0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xf5138ba9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: A notice: an account given this delegation accepts a call signed by its
    own key.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: handleOps (DfnsSmartAccount.sol:38) requires address(this) == recovered signer (line 48); delegated-account differential: own key passes, other key reverts."
  claims: "1950f0b5ffcc1497d85669b5f8d33e3b980774159ff2dd5b5abdf74d8c4ae469"
related: []
---

## What happens

An account given this delegation runs handleOps when the call is signed by the account's own key. One other key reverts. The code requires the recovered signer to equal the account's own address.

## Evidence

- [handleOps](https://etherscan.io/address/0xf5138ba9777a42f76437ecd5f3cdb96decd72b4e#code) compares the recovered signer with the address the code runs at.

## Reviewer notes

### Mechanism

recover: the signed call requires the recovered signer to equal the account itself. accept and reject: the same call on a throwaway account given the delegation, one variable changed (the signing key); the own key passes, the other key reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: name, entry and recover are source checks; accept and reject run the same call, only the signature differs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
