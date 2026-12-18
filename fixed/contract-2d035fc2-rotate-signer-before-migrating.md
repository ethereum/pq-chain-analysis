---
id: contract-2d035fc2-rotate-signer-before-migrating
format: 2
title: Token claim contract's admin signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signing admin's account takes real code; an admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d035fc2d2147748edd3b3059e99bd0fbad929cb#code
  copies: 2
  family: b350786cd3e6d88c453ce3b9462a0308
  upgradeable: 'no'
value:
  usd: 5008
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the admin role to a new key and renounce the old one before moving the signing admin's account to
  real code.
evidence_level: bytecode
checks:
- id: claimall
  selector: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  fn: claimAll(address,address[],address,uint256[],uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has claimAll, which takes a signature (v, r, s)
  for:
  - justification
  - what
- id: claim
  selector: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  fn: claim(address,address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has claim, which takes a signature (v, r, s)
  for:
  - what
- id: grant
  selector: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  fn: grantRole(bytes32,address)
  says: a role's admin can grant the role to a new key
  for:
  - action
  - justification
- id: renounce
  selector: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  fn: renounceRole(bytes32,address)
  says: a holder can drop its own role
  for:
  - action
- id: admin
  call: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab'
  is: 'true'
  says: the key recovered in past claims holds the admin role at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: tx1
  tx: '0x98fab19696ad216c4d72b14e9936926497be0bfc618fd68aba6ebdce3aa982cd'
  to: '0x2d035fc2d2147748edd3b3059e99bd0fbad929cb'
  ok: true
  says: a claimAll call to this contract succeeded
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d035fc2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: a claim pays only on an ECDSA signature whose signer holds DEFAULT_ADMIN_ROLE
    (the refuter read hasRole(0x00, signer) at 0x8f4); the key 0x16f0...72ab holds it and can grant it to a new
    key: INFORMATIONAL PQ-17 (rotate first). emergencyWithdraw pays the admin, not the claimant. Re-rated from LOW
    to INFORMATIONAL. Stays a candidate (bytecode only, other admins open). The refuter agreed and settled the role
    question.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode recovers the claim digest with ecrecover and then requires hasRole(0, signer) (PUSH0 at 0x8f4 before the jump to 0x746), and the recovered key holds role 0 with no code at the block, so claims stop only if that key migrates: PQ-17, INFORMATIONAL, rotatable via grantRole/renounceRole."
  claims: "fb98fc21d9a65d783841c5c0e872fed1d36890feffe661ffb9962575a973b696"
related: []
---

## What happens

This unverified contract pays out token claims (claim and claimAll) when a key holding its admin role signs them with ECDSA. If that key's account moves to real code, its signatures stop counting and claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [A claimAll transaction](https://etherscan.io/tx/0x98fab19696ad216c4d72b14e9936926497be0bfc618fd68aba6ebdce3aa982cd) paid a claim signed by the admin key.

## Reviewer notes

### Mechanism

claimAll (0x3314a255) and claim (0x8151ca5e) take a signature (v, r, s) and a deadline, recover the signer through the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0xc79), and check it holds a role in the OpenZeppelin-style AccessControl map (slot 0). The bytecode holds no 32-byte role constant other than event topics, so the role checked is the default admin role (0). 0x16f0c3c0 is the only address recovered in 17 claims (blocks 20,990,740 to 23,093,625) and holds role 0 at the block. grantRole (0x2f2ff15d) and revokeRole (0xd547741f) are gated by the role's admin; renounceRole (0x36568abe) lets a holder drop its own role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS (all remaining gas).
- Ruled out: an upgrade path: the code has no proxy slots and no delegatecall.
- Ruled out: a direct-call alternative for users: claims need the admin's signature.
- Ruled out: the copy of this code (one more address): not reviewed here, holds no value per the study's data.

### Questions

- Which other addresses hold the admin role (only RoleGranted logs show it)? The signer recovered in claims is 0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab.
- The decompiler could not read claim and claimAll; the comparison with role 0 is inferred from the bytecode holding no other role constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
