---
id: distributor-1d7d11b2-rotate-signer-before-migrating
format: 2
title: Distributor claims stop if its platform signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the platform signer's account takes real code; the role's admin can grant a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x82e544d58eb9678bd8fa75069f99b53a2d44efb6'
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
  line: 344
  has: address signerPlatform = ECDSA.recover(digest, claimSignaturePlatform);
  says: claims recover the platform signature with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: plat-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  lines:
  - 345
  - 347
  has: revert UnauthorizedPlatformSigner(signerPlatform);
  says: a claim reverts unless the recovered address holds SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: carry-recover
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 451
  has: address signerPlatform = ECDSA.recover(digest, platformSignature);
  says: carry withdrawals recover the platform signature with plain ECDSA
  for:
  - what
- id: carry-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 452
  has: if (!hasRole(SIGNER_ROLE, signerPlatform)) {
  says: carry withdrawals also require a SIGNER_ROLE holder
  for:
  - what
- id: zero-revert
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on an invalid signature
  for:
  - what
- id: signer-count
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  says: the platform signer is 0x28fbfa68…cc3f
  for:
  - evidence-2
  - what
- id: s-code
  code: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  is: empty
  says: the platform signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  for:
  - action
  - evidence-2
- id: eng-manager
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  for:
  - action
  - evidence-2
- id: m-code
  code: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: empty
  says: the role admin is an account without code
  for:
  - action
- id: m-nonce
  nonce: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 322
  says: the role admin has nonce 322, a live key
  for:
  - action
- id: grant
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: token
  call: '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  fn: token()(address)
  is: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  says: the distributed token is 0x93a2db22…10f5
  for:
  - evidence-3
- id: hyper-bal
  call: '0x93a2db22b7c736b341c32ff666307f4a9ed910f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82'
  is: 61203103039643269270327
  says: the proxy holds about 61,203 of the token (Hyperlane, HYPER)
  for:
  - evidence-3
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 and 451-454 recover the platform signature with plain ECDSA and require SIGNER_ROLE (one empty-code holder); no ERC-1271 path; role admin can rotate."
  claims: "3f254f79e39f57391a7aab8e02b4b724ec4c7e7283e6984d57a16f84183aa089"
related: []
---

## What happens

Claims and carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, they revert until a new signer is granted; an EIP-7702 delegation keeps working. The proxy holds about 61,203 HYPER.

## Evidence

- [Claims](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; there is no ERC-1271 path for it.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x1d7d11b24cae72a7b8ef1b8993ab7e14d6cdcc82) is enabled and distributes Hyperlane (HYPER).

## Reviewer notes

### Mechanism

_release (Distributor.sol 336-347) checks the claimer through OpenZeppelin SignatureChecker, then recovers the platform signature with ECDSA.recover and reverts UnauthorizedPlatformSigner unless the address holds SIGNER_ROLE; withdrawCarry does the same (445-454). A signer with real code recovers nothing under EIP-8151, so ECDSA.recover reverts. SIGNER_ROLE's admin is ENG_MANAGER_ROLE (line 221), held by a live account without code that can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: claimer's signature: goes through SignatureChecker, which asks a claimer with code through ERC-1271; not affected.
- Ruled out: same code as the filed card distributor-c736a9e9-rotate-signer-before-migrating: the proxy points to the same implementation, with the same signer and role admin, but a different token (HYPER, not USDC) and its own balance.
- Ruled out: direct path: no function pays a claimer without the platform signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
