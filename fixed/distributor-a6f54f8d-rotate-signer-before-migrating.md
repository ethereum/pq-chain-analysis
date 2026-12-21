---
id: distributor-a6f54f8d-rotate-signer-before-migrating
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
  address: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x7ce44f2b84183d901aa2a705ecc5cff3f330554f'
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
- id: zero-sig
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is marked invalid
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
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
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
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: eng-manager
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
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
- id: grant
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
- id: enabled
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  fn: isEnabled()(bool)
  is: true
  says: claims are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: token
  call: '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  fn: token()(address)
  is: '0xfab99fcf605fd8f4593edb70a43ba56542777777'
  says: the distributed token is ZBT
  for:
  - evidence-3
- id: zbt-bal
  call: '0xfab99fcf605fd8f4593edb70a43ba56542777777'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa6f54f8d29bc0a58d1308243860b2e1e7245680a'
  is: 192319691645075697461467
  says: the proxy holds about 192,320 ZBT
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 recovers the platform signature with ECDSA and requires SIGNER_ROLE; one signer without code, grantable by a live admin; no ERC-1271 path for it."
  claims: "334e8d67db025f15e4cfc65ceddb8f23c226749ed5f406e8c41f5e366da58948"
related: []
---

## What happens

Claims need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, claims revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0xa6f54f8d29bc0a58d1308243860b2e1e7245680a) is enabled and holds ZBT tokens; only a platform sender may submit claims.

## Reviewer notes

### Mechanism

_release (Distributor.sol 336-347) checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover and reverts UnauthorizedPlatformSigner unless the address holds SIGNER_ROLE. Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts, and every claim fails. SIGNER_ROLE's admin is ENG_MANAGER_ROLE, held by a live account without code that can grant a new signer. This proxy runs the same implementation as the parent card's contract, with its own token (ZBT) and its own signer set read here.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker (ERC-1271 for claimers with code): not affected.
- Ruled out: a direct path paying a claimer without the platform signature: not read for this address; whose money is held is not shown, so whose is left empty.
- Ruled out: the proxy held no ZBT at blocks 26,000,000 and 26,300,000; it is funded and enabled at the pinned block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
