---
id: redeemcontract-f23e3c42-rotate-signer-before-migrating
format: 2
title: Redemption signatures stop working if the signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key moves to real code; the factory's admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  name: RedeemContract
  code: verified
  code_url: https://etherscan.io/address/0xf23e3c427038f3dede81d9b900300c31464bc145#code
  copies: 3
  family: 9df1c9a358efce7f6101e8a56200f1f6
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the redeem signer role to a new key and revoke the old one before moving the signer's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  file: src/Redeem.sol
  line: 99
  has: address signer = ECDSA.recover(structHash, _v, _r, _s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  file: src/Redeem.sol
  lines:
  - 101
  - 107
  has: IAccessControl(factory).hasRole(REDEEM_SIGNER_ROLE, signer)
  says: the recovered signer must hold the redeem signer role or the admin role on the factory
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  file: src/Redeem.sol
  line: 61
  has: ISaleCallee(info.sale).redeem(_receiver, _amount, _option);
  says: after the check the redemption is passed to the project's sale
  for:
  - what
- id: factory
  call: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  fn: factory()(address)
  is: '0xddfd84290166b373f34440fef99c05e498f71a84'
  says: the factory whose roles decide the signer
  for:
  - notes
- id: sale
  call: '0xd5bee6f8eb4bfcc30d74c1274cfc73a459a4b11e'
  data: '0x687e03a2000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  is: 0x
  says: the project's sale accepts a redeem call from this contract at the block
  for:
  - what
- id: saleredeem
  call: '0xd5bee6f8eb4bfcc30d74c1274cfc73a459a4b11e'
  fn: redeemAddress()(address)
  is: '0xf23e3c427038f3dede81d9b900300c31464bc145'
  says: the sale names this contract as its redeem address
  for:
  - notes
- id: roleadmin
  call: '0xddfd84290166b373f34440fef99c05e498f71a84'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role governs the redeem signer role
  for:
  - evidence-2
- id: admin
  call: '0xddfd84290166b373f34440fef99c05e498f71a84'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924'
  is: true
  says: 0xd67b…e924 holds the factory's admin role
  for:
  - action
  - evidence-2
  - justification
- id: adminlive
  nonce: '0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924'
  is: 249
  says: the admin account has sent 249 transactions
  for:
  - notes
- id: grant
  call: '0xddfd84290166b373f34440fef99c05e498f71a84'
  data: '0x2f2ff15dae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924'
  is: 0x
  says: the admin can grant the redeem signer role to a new key
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  call: '0xddfd84290166b373f34440fef99c05e498f71a84'
  data: '0xd547741fae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e300000000000000000000000069cd6ed2c39cc314b62330174c35315fb41927b0'
  from: '0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924'
  is: 0x
  says: the admin can revoke the redeem signer role from the current key
  for:
  - action
  - evidence-2
- id: grantother
  call: '0xddfd84290166b373f34440fef99c05e498f71a84'
  data: '0x2f2ff15dae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: an account without the admin role cannot grant the role
  for:
  - notes
- id: signer
  call: '0xddfd84290166b373f34440fef99c05e498f71a84'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3'
  - '0x69cd6ed2c39cc314b62330174c35315fb41927b0'
  is: true
  says: 0x69cd…27b0 holds the redeem signer role
  for:
  - action
- id: signereoa
  code: '0x69cd6ed2c39cc314b62330174c35315fb41927b0'
  is: empty
  says: the redeem signer has no code yet
  for:
  - notes
- id: granted
  logs: '0xddfd84290166b373f34440fef99c05e498f71a84'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3'
  from: 23917521
  to: 23917521
  count: 1
  has: 69cd6ed2c39cc314b62330174c35315fb41927b0
  says: the redeem signer role was granted to 0x69cd…27b0 when the factory was deployed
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
- who: r-f23e3c42, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Redeem forwarder: accepts a redemption only on an ECDSA signature from a key with the factory''s
    redeem signer or admin role, no ERC-1271 path; the sale takes redeems only from this contract. PQ-17 migration
    notice, re-rated LOW to INFORMATIONAL: it breaks only if a signer''s account takes real code, and the factory
    admin (live) can grant the role to a new key first. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Redeem.sol:99-107 recovers the signer with ECDSA only and requires a factory role; the admin EOA can grant and revoke that role, and the sale accepts this contract's redeem call at the block"
  claims: "b668089e70a93e5f1812079d9f59df48034c43f20067f0a3a0faf3f5754f8a28"
related: []
---

## What happens

This contract forwards a user's redemption to the project's sale when an ECDSA signature recovers a key holding the factory's redeem signer or admin role. A signer whose account takes real code no longer counts, so its signed redemptions fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xf23e3c427038f3dede81d9b900300c31464bc145#code) recovers the signer with ECDSA and requires the redeem signer or admin role on the factory.
- The [factory](https://etherscan.io/address/0xddfd84290166b373f34440fef99c05e498f71a84) lets its admin grant and revoke the redeem signer role.

## Reviewer notes

### Mechanism

redeem (Redeem.sol 32-66) reads the project from the factory, then _verifySignature (68-108) requires receiver == msg.sender and the receiver's nonce, hashes the request, recovers the signer with OpenZeppelin ECDSA.recover(hash, v, r, s) (line 99, plain ecrecover, no ERC-1271) and requires the factory's hasRole(REDEEM_SIGNER_ROLE) or hasRole(0x00) for it (101-107). It then calls the sale's redeem (line 61). The factory 0xddfd…1a84 is set in the constructor and has no setter here. The factory (UUPS proxy, implementation 0xccd2…f3d5) has one project whose sale 0xd5be…b11e names this address as redeemAddress; a call from this address to the sale's redeem succeeds at the block, a call from another address reverts NoPermission. The role admin of REDEEM_SIGNER_ROLE is 0x00; 0xd67b…e924 (an EOA, nonce 249) holds it and can grant and revoke the role (simulated). 0x69cd…27b0 was granted REDEEM_SIGNER_ROLE at the factory's deployment (block 23,917,521) and still holds it; it is an EOA that never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature has none (lines 99-107), and ECDSA.recover calls ecrecover (ECDSA.sol line 152).
- Ruled out: a closed path: the sale names this address as redeemAddress and accepts its redeem call at the block, although the sale's enableRedeem() reads false.
- Ruled out: a direct path: the sale's redeem reverts NoPermission for a caller other than this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
