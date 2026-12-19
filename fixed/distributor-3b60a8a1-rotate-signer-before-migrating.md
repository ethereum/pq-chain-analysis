---
id: distributor-3b60a8a1-rotate-signer-before-migrating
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
  address: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x1654928c4922b660cc67fc159970bcafd7a84662'
value:
  usd: 0
  whose: users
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
  - notes
- id: carry-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: if (!hasRole(SIGNER_ROLE, signerPlatform)) {
  says: carry withdrawals also require a SIGNER_ROLE holder
  line: 452
  for:
  - notes
- id: zero-revert
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on an invalid signature
  lines:
  - 166
  - 167
  for:
  - what
- id: impl
  storage: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the implementation whose source was read
  for:
  - notes
- id: signer-count
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: 1
  says: SIGNER_ROLE has one holder here
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - what
- id: signer0
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  says: the platform signer is 0x28fbfa68…cc3f
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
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
- id: s-nonce
  nonce: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  is: 13165
  says: the signer has sent transactions; a live key
  for:
  - notes
- id: role-admin
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: getRoleAdmin(bytes32)(bytes32)
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - justification
- id: eng-manager
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
  for:
  - action
- id: m-code
  code: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: empty
  says: the role admin is an account without code
  for:
  - notes
- id: m-nonce
  nonce: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 322
  says: the role admin has nonce 322, a live key
  for:
  - notes
- id: grant
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - evidence-2
  - justification
- id: enabled
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - notes
- id: forced
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off, so claimers sign too
  for:
  - notes
- id: token
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: token()(address)
  is: '0xcedbea37c8872c4171259cdfd5255cb8923cf8e7'
  says: the distributed token is Anoma (XAN)
  for:
  - notes
- id: xan
  call: '0xcedbea37c8872c4171259cdfd5255cb8923cf8e7'
  fn: balanceOf(address)(uint256)
  is: 866728967510726972593598
  says: the proxy holds about 866,729 XAN
  args:
  - '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  for:
  - evidence-3
  - what
  - whose
- id: carry-zero
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x3b60a8a138fb24caa2a6bf85db1d9731291e7371'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - whose
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  line: 375
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 recovers the platform signature with plain ECDSA and requires SIGNER_ROLE; the one holder has no code; ERC-1271 applies only to the user signer."
  claims: "2ee4879c66cb5617a16191c458a3c06ce40f0a67199685842d6af9da4b9277b3"
related: []
---

## What happens

Claims need a platform signature recovered with ECDSA that must hold SIGNER_ROLE. The one signer's account has no code now; if it takes real code, claims revert until a new signer is granted. It holds about 866,729 XAN.

## Evidence

- [_release](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 can grant the role.
- The [proxy](https://etherscan.io/address/0x3b60a8a138fb24caa2a6bf85db1d9731291e7371) is enabled and holds about 866,729 XAN, with no carry accrued.

## Reviewer notes

### Mechanism

Same implementation as the parent card (storage slot read here). _release (Distributor.sol 336-347) checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover (344) and requires SIGNER_ROLE; withdrawCarry does the same (451-452). A signer with real code recovers nothing and ECDSA.recover reverts. The role admin ENG_MANAGER_ROLE can grant a new signer. Differs from the parent: token is XAN, balance 866,729 XAN.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, so it is not affected (lines 336-339 of the parent card's source).
- Ruled out: a direct path to the same act: no function pays a claimer without the platform signature.
- Ruled out: use in the last 90 days not read: the dossier has no leads and logs cannot be read; the card rests on the balance held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
