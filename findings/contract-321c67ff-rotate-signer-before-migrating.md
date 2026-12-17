---
id: contract-321c67ff-rotate-signer-before-migrating
format: 2
title: Signature validator trusts an account holding one role
status: candidate
severity: INFORMATIONAL
justification: The validator returns its magic value for a signature from a role holder, so that holder's account
  matters.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  code: bytecode
  code_url: https://etherscan.io/address/0x321c67ff4c3d313565131f67568bb6c12fb42ef7#code
  proxy_of: '0x03e66360e081240462ad2f356126fefd68b2f76e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x886eaf3d2b9dfd0a1dd24b82d56a2f487e3616bf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000003e66360e081240462ad2f356126fefd68b2f76e'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - what
- id: sel
  selector: '0x03e66360e081240462ad2f356126fefd68b2f76e'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation's code carries the selector of isValidSignature(bytes32,bytes)
  for:
  - what
- id: role
  call: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  fn: OPERATOR_ROLE()(bytes32)
  is: '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  says: the role id the validator's check uses reads as this value
  for:
  - what
- id: grant
  logs: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  from: 21922443
  to: 21922443
  has: dc4a11eecea1e2e7aa92161909cd7fa6b667a9cd
  says: a RoleGranted log of this role names this account at block 21922443
  for:
  - evidence-1
  - what
- id: hasrole
  call: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xdc4a11eecea1e2e7aa92161909cd7fa6b667a9cd'
  is: true
  says: at the pinned block this account holds the role
  for:
  - evidence-1
  - what
- id: holder-code
  code: '0xdc4a11eecea1e2e7aa92161909cd7fa6b667a9cd'
  is: empty
  says: the account holding the role has no code
  for:
  - what
- id: holder-nonce
  nonce: '0xdc4a11eecea1e2e7aa92161909cd7fa6b667a9cd'
  is: 31
  says: the account holding the role has sent 31 transactions
  for:
  - what
- id: ov-has
  call: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x7d931fd3f5a12c18Cd77f9Cb90ff58E677dF9479'
  override:
    '0x321c67ff4c3d313565131f67568bb6c12fb42ef7':
      stateDiff:
        '0x4e4b6226067353a727f70590132a9bac59da040cf6dfb838e7bd244c48ef1eb2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: with the override, the throwaway signer holds the role
  for:
  - what
- id: ov-not
  call: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x7d931fd3f5a12c18Cd77f9Cb90ff58E677dF9479'
  is: false
  says: without the override, the throwaway signer does not hold the role
  for:
  - what
- id: diff-pass
  call: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413c1af1779438d684c94c8e3b2b89350bcd5de6f48de0a35a4e9daa0ccb875e807ae9a156b2b13ea0f72792b22e0e364c2ae3d90a711ae0aa22a46a57b07cb1b21b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x321c67ff4c3d313565131f67568bb6c12fb42ef7':
      stateDiff:
        '0x4e4b6226067353a727f70590132a9bac59da040cf6dfb838e7bd244c48ef1eb2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with the signer's role membership set by override, isValidSignature returns the ERC-1271 magic value
  for:
  - evidence-2
  - justification
  - what
- id: diff-fail
  call: '0x321c67ff4c3d313565131f67568bb6c12fb42ef7'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413c1af1779438d684c94c8e3b2b89350bcd5de6f48de0a35a4e9daa0ccb875e807ae9a156b2b13ea0f72792b22e0e364c2ae3d90a711ae0aa22a46a57b07cb1b21b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call and signature with no override returns zero
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x321c67ff, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The validator returns its magic value for a signature from a role holder,
    so that holder''s account matters. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: the diff-pass/diff-fail calls flip the answer with only the signer's role set, and the grant, hasRole, holder-code and holder-nonce checks back the 31-transaction no-code holder."
  claims: "d80ccd7de64c090e923f2219ca1c40be83e62f9f60a3fb2362ff0b7d4205adde"
related: []
---

## What happens

The contract returns the ERC-1271 magic value for a signature of an account that holds a stored role, and a different value for an account that does not. One account that holds this role has no code and has sent 31 transactions.

## Evidence

- [Role grant events](https://etherscan.io/address/0x321c67ff4c3d313565131f67568bb6c12fb42ef7#events): the grant of this role to that account is in block 21922443.
- [Implementation code](https://etherscan.io/address/0x03e66360e081240462ad2f356126fefd68b2f76e#code) is not verified; calls show the role decides the answer.

## Reviewer notes

### Mechanism

impl-slot: the proxy runs the implementation. sel: the implementation has the isValidSignature selector. diff-pass and diff-fail: one call, one signature, one throwaway key; only the role membership of that key differs, and the answer changes from zero to the magic value. grant, hasrole, holder-code, holder-nonce: one role holder read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not read: who may grant or revoke the role, whether other accounts hold it, what asks this contract for signatures; the implementation has no verified source.

### Questions

- Who can grant or revoke this role? The implementation is unverified, so no guard was read.
- Does any other account hold this role? Only the grant in block 21922443 was read, not a full list.
- Which contract or service asks this validator for signatures?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
