---
id: distributor-fdaad195-rotate-signer-before-migrating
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
  address: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0xb46c751d5f2e0b295b96b705d19220b97cbe89dd'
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
  - evidence-1
  - what
- id: carry-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 452
  has: if (!hasRole(SIGNER_ROLE, signerPlatform)) {
  says: carry withdrawals also require a SIGNER_ROLE holder
  for:
  - evidence-1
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
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 375
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  for:
  - evidence-3
  - whose
- id: signer-count
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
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
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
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
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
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
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: carry-zero
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - whose
- id: platform-carry-zero
  call: '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - whose
- id: token-bal
  call: '0xb48c6b24f36307c7a1f2a9281e978a9ef2902ba5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  is: 2749570453758705851473654
  says: the proxy holds about 2.75 million IMU at the block
  for:
  - evidence-3
  - whose
- id: token-bal-old
  call: '0xb48c6b24f36307c7a1f2a9281e978a9ef2902ba5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdaad195fd9aac4bcc7a48872a90eb427420601c'
  at: 25000000
  is: 4908679486693153345864622
  says: it held about 4.91 million IMU at block 25,000,000, so it pays out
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 and 451-454 recover the platform signer with plain ECDSA and require SIGNER_ROLE; one codeless signer, live role admin can grant a new one."
  claims: "f147f447146b1609e9e7c04a58c5bf61533e713ff428fafec7fa90108c99e53f"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, they revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0xfdaad195fd9aac4bcc7a48872a90eb427420601c) holds IMU tokens that are paid out to claimers; its balance fell between blocks 25,000,000 and 26,438,999.

## Reviewer notes

### Mechanism

Same implementation as the parent card (0x941dbbc4…409e, read from the EIP-1967 slot here). claim and withdrawCarry are gated by isEnabled and platform-sender-only mode. _release checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing and ECDSA.recover reverts. This deployment: token is Immunefi (IMU), one signer 0x28fb…cc3f with no code, role admin ENG_MANAGER_ROLE held by 0xa906…ef70 (live, nonce 322), who also holds DEFAULT_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, which asks a claimer with code through ERC-1271, so that path is not affected.
- Ruled out: a direct path to the same act: no function pays a claimer without the platform signature (carry withdrawal by role pays the platform's carry only, which is zero here).
- Ruled out: copies: the parent card 0xc736a9e9… and the other copies are separate addresses; this card reads only this proxy's own state (token IMU, not USDC).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
