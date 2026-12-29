---
id: eternitytetra-0046ad4f-rotate-signer-before-migrating
format: 2
title: Merge signature comes from a role holder who must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Merge stops accepting the holder's signature once its account takes real code; the role can be moved
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0046ad4f2f8c963acd0393dc0992851a474554fa'
  name: EternityTetra
  code: verified
  code_url: https://etherscan.io/address/0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b#code
  proxy_of: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  copies: 2
  family: d90f156f33a8e3a18e3ac2cfb76b35a1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the merge-manager role to a new signer before the current holder's account moves to real code.
evidence_level: source
checks:
- id: fn
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 64
  has: function merge(MergeRequest calldata _req) external nonReentrant {
  says: the merge function takes a request that carries a signature
  for:
  - what
- id: rec
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 85
  has: address signer = ECDSAUpgradeable.recover(digest, _req.signature);
  says: merge recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 86
  has: if (!hasRole(MERGE_MANAGER, signer)) {
  says: merge refuses a recovered address that does not hold the merge-manager role
  for:
  - evidence-1
  - justification
  - what
- id: mm
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 33
  has: bytes32 public constant MERGE_MANAGER = keccak256("MERGE_MANAGER");
  says: the merge-manager role is an id the contract names
  for:
  - action
  - evidence-1
  - what
- id: used
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 68
  has: if (mergeRequests[_req.reqId]) {
  says: merge refuses a request id already used
  for:
  - what
- id: exp
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 71
  has: if (_req.expiredTime < block.timestamp) {
  says: merge refuses an expired request
  for:
  - what
- id: grant
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: granting a role needs the role's admin
  for:
  - action
  - justification
- id: revoke
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revoking a role needs the role's admin
  for:
  - notes
- id: dar
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 64
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: the default admin role id is zero
  for:
  - notes
- id: radm
  call: '0x0046ad4f2f8c963acd0393dc0992851a474554fa'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x48f3d75a09faf30245fb1d7f7e9d901ecc3d16b1f4eb49e7ccafd986aa373739'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the merge-manager role is role id zero
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x0046ad4f2f8c963acd0393dc0992851a474554fa'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: rg
  logs: '0x0046ad4f2f8c963acd0393dc0992851a474554fa'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x48f3d75a09faf30245fb1d7f7e9d901ecc3d16b1f4eb49e7ccafd986aa373739'
  from: 19931634
  to: 19931634
  count: 1
  has: decaa0bd754ab5d1f47e27672fae33c900dd1c25
  says: in block 19,931,634 one RoleGranted log for the merge-manager role names this account
  for:
  - evidence-2
- id: hasm
  call: '0x0046ad4f2f8c963acd0393dc0992851a474554fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x48f3d75a09faf30245fb1d7f7e9d901ecc3d16b1f4eb49e7ccafd986aa373739'
  - '0xdecaa0bd754ab5d1f47e27672fae33c900dd1c25'
  is: true
  says: the account holds the merge-manager role at the block
  for:
  - evidence-2
  - what
- id: hasadm
  call: '0x0046ad4f2f8c963acd0393dc0992851a474554fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdecaa0bd754ab5d1f47e27672fae33c900dd1c25'
  is: true
  says: the same account holds role id zero
  for:
  - action
  - justification
  - what
- id: scode
  code: '0xdecaa0bd754ab5d1f47e27672fae33c900dd1c25'
  is: delegation
  target: '0x9c7731f1173ea84e15947205b1493da72cb8d58c'
  says: the account's code is an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: snonce
  nonce: '0xdecaa0bd754ab5d1f47e27672fae33c900dd1c25'
  is: 164
  says: the account has sent 164 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - justification
  - what
- id: mint
  source: '0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b'
  file: contracts/nfts/EternityTetra.sol
  line: 90
  has: _safeMint(_req.recipient, _req.tokenId);
  says: merge mints the requested token id to the request's recipient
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
- who: r-0x0046ad4f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Merge stops accepting the holder''s signature once its account takes real
    code; the role can be moved first.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: merge (EternityTetra.sol:85-86) recovers the signer with ECDSA and requires MERGE_MANAGER; admin is role 0, held by the holder read; paused false; every sentence has a check."
  claims: "31f7701185cb624805b6fdc0aaab34ae0b7c24e86bf85d2d0fe5e02c3fc57bb2"
related: []
---

## What happens

The merge function mints an NFT for a request that an account holding the merge-manager role signed with ECDSA. Merge also refuses an expired request or a used id; paused reads false. An account that moves to real code stops being recovered. The holder read also holds role id zero, the role's admin.

## Evidence

- [merge](https://etherscan.io/address/0x4c9449e0b70b0d5fd58b6fa8a6c55b888ba03e2b#code) recovers the request signature with ECDSA and requires the recovered address to hold the merge-manager role.
- [The role holder read](https://etherscan.io/address/0xdecaa0bd754ab5d1f47e27672fae33c900dd1c25) has sent 164 transactions and its code is an EIP-7702 delegation.

## Reviewer notes

### Mechanism

fn, rec and role show merge recovering with ECDSA and requiring the merge-manager role (mm). radm reads role id zero as its admin and hasadm reads the holder of the role (rg, hasm) holding it; grant and revoke need that admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: paused reads false (paused).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132. Holds.
