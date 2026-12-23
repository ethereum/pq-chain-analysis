---
id: swap-c115114b-rotate-signer-before-migrating
format: 2
title: Stored signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer is a stored key that a setter guarded by the admin-role check can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  name: Swap
  code: verified
  code_url: https://etherscan.io/address/0xc115114b90d9ce90197860d4bfa21f4a47392990#code
  copies: 2
  family: e46e04e34c970270a23095ec6376216e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  file: src/Swap.sol
  lines:
  - 194
  - 202
  has: ecrecover(
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  file: src/Swap.sol
  line: 204
  has: == signer
  says: the recovered address is compared with the stored signer data
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  file: src/Swap.sol
  lines:
  - 271
  - 273
  has: external isAdmin
  says: the setter that replaces the stored signer data carries the admin check
  for:
  - justification
- id: adminmod
  source: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  file: src/Swap.sol
  lines:
  - 74
  - 77
  has: hasRole(DEFAULT_ADMIN_ROLE, _msgSender())
  says: the admin check requires the default admin role
  for:
  - justification
- id: stored
  call: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  fn: kycSignerData()(bytes)
  is: '0x000000000000000000000000e20547451d486c7d0223aeea2cc2bb56598e5d7b'
  says: the stored signer data holds the address e205...5d7b
  for:
  - justification
  - what
- id: signer-code
  code: '0xe20547451d486c7d0223aeea2cc2bb56598e5d7b'
  is: empty
  says: the stored signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xe20547451d486c7d0223aeea2cc2bb56598e5d7b'
  is: 0
  says: the stored signer account has sent no transaction at the block
  for:
  - what
- id: paused
  call: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  fn: paused()(bool)
  is: true
  says: the pause flag reads true
  for:
  - what
- id: admin-count
  call: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - notes
- id: admin-code
  code: '0x7e79a9b8c8cd7af4fc370713c01c5c0cdf952066'
  is: contract
  says: the account at index 0 of the admin role holds code
  for:
  - notes
- id: admin-member
  call: '0xc115114b90d9ce90197860d4bfa21f4a47392990'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x7E79a9B8c8Cd7af4fc370713C01c5C0CDf952066'
  says: the first member of the default admin role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc115114b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is a stored key that a setter guarded by the admin-role check
    can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover (Swap.sol 194-202) and == stored signer (204) are read; updateKycSigner is isAdmin (271-273) with the DEFAULT_ADMIN_ROLE check (74-77); kycSignerData returns e205...5d7b, which has no code and nonce 0; paused() reads true. Admin-role member is a contract and how it reaches the setter is stated as an open question, so the card stays a candidate (rule 6: it states what it read and does not claim live/closed)."
  claims: "4e0c8a9e54d1571926a90030c7c395466c5907ccb9024cf0d4890046c986763c"
related: []
---

## What happens

The contract recovers a signature with ecrecover and compares it with the stored signer. The pause flag reads true at the block; the stored signer's account holds no code and has sent no transaction.

## Evidence

- [isAllowed](https://etherscan.io/address/0xc115114b90d9ce90197860d4bfa21f4a47392990#code) recovers the signer with ecrecover and compares it with the stored value.

## Reviewer notes

### Mechanism

recover and compare show the recovered address is matched with the stored signer (stored). setter and adminmod show the admin-role check guards the replacement. paused reads the pause flag.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: admin-count, admin-member and admin-code: the default admin role has one member at the block, an account that holds code; how it reaches the setter is unread.

### Questions

- The account holding the admin role at the block is a contract; how it calls the setter is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
