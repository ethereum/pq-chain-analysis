---
id: cdkdatacommittee-997cfb08-rotate-signer-before-migrating
format: 2
title: 'zkFair data committee: replace a member before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a member moves its account to real code; the owner can replace the member set
  with setupCommittee.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x997cfb0838544f68e59f877edc905001456f125b'
  name: CDKDataCommittee
  code: verified
  code_url: https://etherscan.io/address/0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc#code
  proxy_of: '0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb57b9101dec7dc1635b576fff71f2f522c970ef3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a member's address with setupCommittee before that member moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc'
  file: CDKDataCommittee.sol
  has: address currentSigner = ECDSA.recover(
  says: each signature is recovered with ECDSA
  line: 1333
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc'
  file: CDKDataCommittee.sol
  has: if (committeeAddr == currentSigner) {
  says: the signer must be in the committee list
  line: 1344
  for:
  - what
- id: setup
  source: '0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc'
  file: CDKDataCommittee.sol
  has: ) external onlyOwner {
  says: the owner replaces the committee
  lines:
  - 1259
  - 1263
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x997cfb0838544f68e59f877edc905001456f125b'
  fn: owner()(address)
  is: '0xa57c2b747193fe3f9cc8bea89103b7d76b8a0c70'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xa57c2b747193fe3f9cc8bea89103b7d76b8a0c70'
  is: empty
  says: the owner has no code
  for:
  - justification
- id: req
  call: '0x997cfb0838544f68e59f877edc905001456f125b'
  fn: requiredAmountOfSignatures()(uint256)
  is: 3
  says: three signatures required
  for:
  - what
- id: n
  call: '0x997cfb0838544f68e59f877edc905001456f125b'
  fn: getAmountOfMembers()(uint256)
  is: 5
  says: five members
  for:
  - what
- id: m0
  code: '0x033a75b6b0fc26edf60e99c4172eb5f87e733ca2'
  is: empty
  says: member 0 has no code
  for:
  - what
- id: m1
  code: '0x061d273bef947bd0ef2b828526e710eea0f297ae'
  is: empty
  says: member 1 has no code
  for:
  - what
- id: m2
  code: '0x9231622437bd57349cc9a15cdec5383627deba17'
  is: empty
  says: member 2 has no code
  for:
  - what
- id: m3
  code: '0x9d8616545c9941138832eebc58cb498e0ef21a13'
  is: empty
  says: member 3 has no code
  for:
  - what
- id: m4
  code: '0xfe1da7cad939805d4a889822357c348177a5118d'
  is: empty
  says: member 4 has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-997cfb08, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''zkFair data committee: replace a member before its account takes real code''. zkFair''s data committee
    accepts batch data when three of its five members sign with ECDSA. A member whose account takes real code no
    longer counts; an EIP-7702 delegation keeps working. No member has code today. Replace a member''s address with
    setupCommittee before that member moves its account to real code. INFORMATIONAL PQ-17 (confirmed), kept from
    the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

zkFair's data committee accepts batch data when three of its five members sign with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. No member has code today.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x63150fa72c1c9ff8fe4438f8355927d3415b0fdc#code) recovers each signature with ECDSA; setupCommittee, owner only, replaces the members.

## Reviewer notes

### Mechanism

verifySignatures (lines 1308-1354) recovers requiredAmountOfSignatures signatures with ECDSA.recover and requires each signer to appear, in order, in the address list whose hash equals committeeHash. setupCommittee (lines 1259-1295, onlyOwner) rewrites the members and the hash. The owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for members with code: none in verifySignatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
