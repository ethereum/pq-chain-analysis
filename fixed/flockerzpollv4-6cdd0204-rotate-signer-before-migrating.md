---
id: flockerzpollv4-6cdd0204-rotate-signer-before-migrating
format: 2
title: Flockerz poll signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cdd02048323c30e8d715c3e0827bc47c70d36f4'
  name: FlockerzPollV4
  code: verified
  code_url: https://etherscan.io/address/0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a#code
  proxy_of: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  copies: 2
  family: caa66f09ce07af8b805984050de98d4d
  upgradeable: 'yes'
  admin: '0x622e1cf74274dd151bd71e1ff80ef35357f7e6c6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/FlockerzPollV4.sol
  lines:
  - 384
  - 388
  has: SIGNER_ROLE,
  says: _verifySignature requires the recovered address to hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/ECDSALib.sol
  line: 33
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: f-init
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/FlockerzPollV4.sol
  line: 157
  has: if (!_verifySignature(encodedData, signature))
  says: initiatePoll checks the signature
  for:
  - what
- id: f-pub
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/FlockerzPollV4.sol
  line: 227
  has: if (!_verifySignature(encodedData, signature))
  says: publishPolls checks the signature
  for:
  - what
- id: f-end
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/FlockerzPollV4.sol
  line: 258
  has: if (!_verifySignature(encodedData, signature))
  says: endPoll checks the signature
  for:
  - what
- id: f-ref
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/FlockerzPollV4.sol
  line: 446
  has: if (!_verifySignature(encodedData, signature))
  says: refundPoll checks the signature
  for:
  - what
- id: claim
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: contracts/FlockerzPollV4.sol
  lines:
  - 308
  - 314
  has: MerkleProof.verify(
  says: claimReward checks a merkle proof, not a signature
  for:
  - what
- id: roleadmin
  call: '0x6cdd02048323c30e8d715c3e0827bc47c70d36f4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
- id: grant
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke it
  for:
  - action
  - evidence-2
- id: admin-default
  call: '0x6cdd02048323c30e8d715c3e0827bc47c70d36f4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9faf75b31211a8b9a85fdfb331d84f9ac38e532f'
  is: true
  says: 0x9faf…532f holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x6cdd02048323c30e8d715c3e0827bc47c70d36f4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf0a10b7b041fdcb6b8a36269e224970c110459f8'
  is: true
  says: 0xf0a1…59f8 holds SIGNER_ROLE
  for:
  - action
  - what
- id: signer-code
  code: '0xf0a10b7b041fdcb6b8a36269e224970c110459f8'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: paused
  call: '0x6cdd02048323c30e8d715c3e0827bc47c70d36f4'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: granted-at-deploy
  logs: '0x6cdd02048323c30e8d715c3e0827bc47c70d36f4'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x000000000000000000000000f0a10b7b041fdcb6b8a36269e224970c110459f8'
  from: 21864666
  to: 21864666
  count: 1
  says: the signer role was granted to 0xf0a10b7b at deployment
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-6cdd0204, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''one account holds the role'' has no check (the role is not enumerable); the card should
    say ''the account granted the role at deployment still holds it'', which the deploy-block RoleGranted log and
    hasRole back (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; FlockerzPoll proxy''s create/publish/end/refund need an ECDSA signature
    from a SIGNER_ROLE holder; the admin 0x9faf can grant and revoke. Not paused. Reader corrected what-2 per the
    refuter''s one objection: the account granted the role at deployment still holds it (logs check at block 21,864,666),
    not that it is the only holder. Parent of #1894''s copy 0xfce386ff.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: poll calls need SIGNER_ROLE ECDSA signature; admin grants/revokes; state stated: not paused, role granted at deploy (logs)"
  claims: "2d801f98e44be7b2bb973c50edbd88def46b754acd352206e60dc5bdd72f6b70"
- who: "skylenet:T-01a265ec-def8-7538-8429-73d9581909d5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: renewal for family and two copies: all claims re-run ok at the block; the study's runner table lists two proxies on the code, this one and 0xfce386ff"
  claims: "945e2a26dba668674a491682d27bd9741db833ff12776f93b79af006ec4af171"
related: []
---

## What happens

Creating, publishing, ending and refunding a poll need an ECDSA signature from a signer-role holder. It is not paused; the account granted that role at deployment still holds it. If that account takes real code, these calls fail; an EIP-7702 delegation keeps working. Claims need no signature.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xb32f3ccc93f9f1e7af6c68c1a53ad8c7bf67969a#code) accepts a signature only if the ECDSA-recovered address holds the signer role.
- The [admin](https://etherscan.io/address/0x9faf75b31211a8b9a85fdfb331d84f9ac38e532f) holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy runs FlockerzPollV4. initiatePoll, publishPolls, endPoll and refundPoll call _verifySignature (lines 380-389), which recovers keccak256(data) as an eth-signed message with ECDSALib.recover (plain ecrecover, ECDSALib line 33) and requires hasRole(SIGNER_ROLE, recovered). There is no ERC-1271 path. The SIGNER_ROLE admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), so its holder can grantRole/revokeRole (AccessControlUpgradeable lines 143, 158). At the block, SIGNER_ROLE is held by 0xf0a10b7b041fdcb6b8a36269e224970c110459f8 (no code, nonce 0, granted at initialize). DEFAULT_ADMIN_ROLE and ADMIN_ROLE are held by 0x9faf75b31211a8b9a85fdfb331d84f9ac38e532f (no code, nonce 0, presumed live), which also owns the ProxyAdmin. claimReward pays from a merkle root set at endPoll and needs no signature; withdraw lets ADMIN_ROLE send FLOCK to the beneficiary.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature and ECDSALib have none (lines 380-389; ECDSALib lines 4-34).
- Ruled out: address(0) holding SIGNER_ROLE, which would let a bad signature pass: hasRole(SIGNER_ROLE, 0x0) is false.
- Ruled out: a paused path: paused() is false at the block.
- Ruled out: funds locked by a dead signed path: claimReward needs no signature and ADMIN_ROLE can withdraw FLOCK.
- Ruled out: a fixed gas amount for the recovery: ECDSALib uses Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: states its family and two copies: 0xfce386ff7552f5aa1752a49449ad4532f2c39fcf runs the same code on another implementation, 0x8c1384ee (its EIP-1967 slot at block 26,438,999); its copy card is filed from this one (task #1894).
