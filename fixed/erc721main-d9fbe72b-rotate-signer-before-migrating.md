---
id: erc721main-d9fbe72b-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer on real code is no longer recovered; an admin-role holder can grant the signer role to another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  name: ERC721Main
  code: verified
  code_url: https://etherscan.io/address/0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key with grantRole before moving the current signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  file: ERC721Main.sol
  line: 1560
  has: contract ERC721Main is
  says: the contract's name
  for:
  - name
- id: recover
  source: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  file: ERC721Main.sol
  lines:
  - 1647
  - 1654
  has: ECDSA.recover(keccak256(abi.encodePacked(this, _tokenURI)), signature);
  says: the signature is recovered with ECDSA in the whole helper
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  file: ERC721Main.sol
  line: 1651
  has: hasRole(SIGNER_ROLE, signer),
  says: the recovered signer must hold the signer role
  for:
  - evidence-1
  - what
- id: grant
  source: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  file: ERC721Main.sol
  line: 1345
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole requires the caller to hold the role's admin role
  for:
  - action
  - justification
- id: adminrole
  call: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin role is the default admin role
  for:
  - action
  - justification
- id: rolegrant
  logs: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x00000000000000000000000052930964f648b24b3402a70d265d6a23ed8d5911'
  from: 12606887
  to: 12606887
  count: 1
  says: the signer role was granted to this account
  for:
  - what
- id: holds
  call: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x52930964f648b24b3402a70d265d6a23ed8d5911'
  is: 'true'
  says: that account holds the signer role at the block
  for:
  - what
- id: adminholds
  call: '0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x52930964f648b24b3402a70d265d6a23ed8d5911'
  is: 'true'
  says: the same account holds the default admin role at the block
  for:
  - action
  - justification
- id: scode
  code: '0x52930964f648b24b3402a70d265d6a23ed8d5911'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: snonce
  nonce: '0x52930964f648b24b3402a70d265d6a23ed8d5911'
  is: 0
  says: the signer's account nonce
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd9fbe72b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer on real code is no longer recovered; an admin-role holder can grant
    the signer role to another key.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by recover, role, grant, adminrole, adminholds, holds, scode and snonce; mint has no pause or cap guard in source, so the signed path is open."
  claims: "3bf6cd6ce764b346a35b5d0bab7a2855d0fb18462c21a458a4e362ad7b4a1db5"
related: []
---

## What happens

Minting recovers a signature with ECDSA and requires the signer to hold the signer role. This account holds the role; it has no code and its nonce reads 0.

## Evidence

- [mint](https://etherscan.io/address/0xd9fbe72bd4d89be2dcdb73818d4a7c1cd3715f18#code) checks the signature through a helper that recovers the signer with ECDSA and requires the signer role.

## Reviewer notes

### Mechanism

recover and role: the signature check recovers the signer and requires the signer role. grant: the role's setter has an admin-role guard; adminrole reads the role admin, adminholds reads the same account holding it. rolegrant, holds, scode, snonce: the account holding the signer role at the block, its code and its nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the helper (recover check, lines 1647-1654) has none for signers with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
