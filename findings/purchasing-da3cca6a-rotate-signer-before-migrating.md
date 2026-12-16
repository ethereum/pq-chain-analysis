---
id: purchasing-da3cca6a-rotate-signer-before-migrating
format: 2
title: Signer role holders must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A purchase signature must recover to a signer-role holder; an account on real code stops recovering.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  name: Purchasing
  code: verified
  code_url: https://etherscan.io/address/0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: verify
  source: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  file: Purchasing.sol
  lines:
  - 717
  - 722
  has: return hasRole(SIGNER_ROLE, ECDSA.recover(digest, signature));
  says: the signature check recovers with ECDSA and tests the signer role
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  file: Purchasing.sol
  lines:
  - 687
  - 689
  has: require(_verify(_hash(packIds, blockNum, amount, account), signature), "Invalid signature");
  says: the pack purchase call requires that check to pass
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  file: Purchasing.sol
  line: 677
  has: SIGNER_ROLE = keccak256("SIGNER_ROLE")
  says: the signer role id
  for:
  - what
- id: roleid
  call: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: the role id value
  for:
  - notes
- id: grant
  logs: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 13717314
  to: 13717314
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x00000000000000000000000072d622dfea5785d0a4e3a2d3838bedfead99aaf9'
  count: 1
  says: the account was granted the signer role in this block
  for:
  - what
- id: holds
  call: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x72d622dfea5785d0a4e3a2d3838bedfead99aaf9'
  is: 'true'
  says: the account holds the signer role at the block
  for:
  - what
- id: nocode
  code: '0x72d622dfea5785d0a4e3a2d3838bedfead99aaf9'
  is: empty
  says: the account has no code
  for:
  - what
- id: nonce
  nonce: '0x72d622dfea5785d0a4e3a2d3838bedfead99aaf9'
  is: 0
  says: the account has sent no transaction
  for:
  - what
- id: gate
  source: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  file: Purchasing.sol
  line: 367
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: granting a role requires the admin role of that role
  for:
  - notes
- id: admin
  call: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin role is the zero role id
  for:
  - notes
- id: name
  source: '0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd'
  file: Purchasing.sol
  line: 676
  has: contract Purchasing is AccessControl {
  says: the contract's name
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xda3cca6a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A purchase signature must recover to a signer-role holder; an account on
    real code stops recovering. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: purchasePacks requires _verify (lines 687-689), which is hasRole(SIGNER_ROLE, ECDSA.recover(...)) with no ERC-1271 branch (717-722); the grant log, hasRole, empty code and nonce 0 back the account claims; no source guard closes the path beyond the signature expiry."
  claims: "876c4fc60a370f09af191d8c786e9b3c726fb96e84febfbbf7944ce5e9f088d3"
related: []
---

## What happens

A pack purchase needs a signature that recovers to an account holding the signer role. The account read as holding the role at the block has no code and has sent no transaction. If it moves to real code, its signatures stop counting.

## Evidence

- [Purchasing](https://etherscan.io/address/0xda3cca6abc13b7d1cb09a6bdfa0e89c1336647cd#code) recovers the signer with ECDSA and checks that it holds the signer role.

## Reviewer notes

### Mechanism

verify and entry: the purchase call requires the signature check, which recovers with ECDSA and tests the role. grant, holds, nocode, nonce: the account granted the role at one block still holds it and has no code and nonce 0. gate and admin: the grant function requires the admin of the role, which reads the zero role id.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the signature check body in verify has none (whole function, lines 717-722).

### Questions

- Who holds the role id 0x00 (the admin of the signer role) at block 26438999, and so can replace the signer? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
