---
id: distributor-e186ceed-rotate-signer-before-migrating
format: 2
title: Distributor claims stop if its platform signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the one platform signer moves to real code; the role admin can grant a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x4d9561b55146b104651d7ff5f5a4085da560676b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new platform key from 0xa90621a8…ef70 before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: plat-recover
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: address signerPlatform = ECDSA.recover(digest, claimSignaturePlatform);
  says: claims recover the platform signature with plain ECDSA
  line: 344
  for:
  - evidence-1
  - what
- id: plat-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: revert UnauthorizedPlatformSigner(signerPlatform);
  says: a claim reverts unless the recovered address holds SIGNER_ROLE
  lines:
  - 345
  - 347
  for:
  - evidence-1
  - justification
  - what
- id: carry-recover
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: address signerPlatform = ECDSA.recover(digest, platformSignature);
  says: carry withdrawals recover the platform signature with plain ECDSA
  line: 451
  for:
  - evidence-1
  - what
- id: carry-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: if (!hasRole(SIGNER_ROLE, signerPlatform)) {
  says: carry withdrawals also require a SIGNER_ROLE holder
  line: 452
  for:
  - evidence-1
  - what
- id: signer-count
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE has exactly one holder
  is: 1
  for:
  - evidence-2
  - justification
  - what
- id: signer0
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  says: the platform signer is 0x28fbfa68…cc3f
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  for:
  - evidence-2
  - what
- id: s-code
  code: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  says: the platform signer has no code at the block
  is: empty
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  for:
  - evidence-2
  - justification
- id: eng-manager
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  for:
  - action
  - evidence-2
- id: m-code
  code: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: the role admin is an account without code
  is: empty
  for:
  - action
- id: grant
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: the role admin can grant SIGNER_ROLE to a new key
  is: 0x
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: isEnabled()(bool)
  args: []
  says: claims are enabled
  is: true
  for:
  - evidence-3
- id: balance
  call: '0xc4441c2be5d8fa8126822b9929ca0b81ea0de38e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  says: the proxy holds 267,859 USUAL
  is: 267859163946863915363221
  for:
  - evidence-3
- id: token
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: token()(address)
  args: []
  says: the distributed token is USUAL
  is: '0xc4441c2be5d8fa8126822b9929ca0b81ea0de38e'
  for:
  - evidence-3
- id: carry-zero
  call: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  fn: totalCarryGenerated()(uint256)
  args: []
  says: no carry has been generated
  is: 0
  for:
  - evidence-3
- id: impl
  storage: '0xe186ceedee426d6c4fa0eb28094089bd049623d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: this proxy runs implementation 0x941dbbc4…409e
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol 344-347 and 451-452 ECDSA.recover the platform signature and require SIGNER_ROLE (one no-code holder); ERC-1271 is only used for the user signature."
  claims: "d95ad25572f1a9b6ac31a1d712504e9080f5679662fb879d5ae41c0b02dbe9ca"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and held by SIGNER_ROLE. If the one signer's account takes real code, they revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [Distributor](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 can grant it.
- The [proxy](https://etherscan.io/address/0xe186ceedee426d6c4fa0eb28094089bd049623d1) holds 267,859 USUAL, undistributed; claims are enabled and no carry has built up.

## Reviewer notes

### Mechanism

Same implementation as the filed Distributor card (checked by the implementation slot). _release (Distributor.sol 336-347) recovers the platform signature with ECDSA.recover and reverts unless the address holds SIGNER_ROLE; withdrawCarry (451-452) does the same. Under EIP-8151 a signer with real code recovers nothing and ECDSA.recover reverts. The role admin ENG_MANAGER_ROLE can grant a new signer. This address's own signer, admin and balance were read here; they match the parent's signer and admin, but the token (USUAL) and balance differ.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's own signature goes through SignatureChecker, which asks a claimer with code through ERC-1271: not affected.
- Ruled out: whose is left empty: no check shows whose the held USUAL is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
