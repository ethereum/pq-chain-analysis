---
id: distributor-177f1a77-rotate-signer-before-migrating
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
  address: '0x177f1a778befba685262554506f89eb061be94fc'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0xe3d219691c37af21a0d666bb2baafd266b0ae8dd'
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
  - justification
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
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  line: 375
  for:
  - whose
- id: signer-count
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: getRoleMemberCount(bytes32)(uint256)
  says: SIGNER_ROLE has exactly one holder
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: getRoleMember(bytes32,uint256)(address)
  says: the platform signer is 0x28fbfa68…cc3f
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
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
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: getRoleAdmin(bytes32)(bytes32)
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  for:
  - action
  - evidence-2
  - justification
- id: eng-manager
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: getRoleMember(bytes32,uint256)(address)
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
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
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: isEnabled()(bool)
  says: claims are enabled
  is: true
  for:
  - evidence-3
- id: token
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: token()(address)
  says: the distributed token is wOCT
  is: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  for:
  - notes
- id: wtoken-bal
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: balanceOf(address)(uint256)
  says: the proxy holds 754,186.18 wOCT (6 decimals)
  args:
  - '0x177f1a778befba685262554506f89eb061be94fc'
  is: 754186182730
  for:
  - evidence-3
  - whose
- id: carry-zero
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: totalCarryGenerated()(uint256)
  says: no carry has been generated
  is: 0
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x177f1a778befba685262554506f89eb061be94fc'
  fn: carryWithdrawablePlatform()(uint256)
  says: the platform has no carry to withdraw
  is: 0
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol 344-347 recovers the platform signature with ECDSA and requires SIGNER_ROLE; one signer without code; ENG_MANAGER can grant a new one; no ERC-1271 path for the platform."
  claims: "ebc3eda72408a1ad6a59ced01ea4eb9c515a04625a34c91c2e861546126601e2"
related: []
---

## What happens

This Distributor pays claims only with a platform signature recovered by ECDSA and held by SIGNER_ROLE. If its one signer's account takes real code, claims revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x177f1a778befba685262554506f89eb061be94fc) holds about 754,186 wOCT with no carry built up; claims are enabled.

## Reviewer notes

### Mechanism

_release (Distributor.sol 336-347) checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts UnauthorizedPlatformSigner unless the address holds SIGNER_ROLE. Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts. SIGNER_ROLE's admin is ENG_MANAGER_ROLE, held by a live account without code, which can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: same implementation as the parent card (EIP-1967 slot read at the block); this deployment's own state differs: token is wOCT, not USDC, and the proxy admin is a different ProxyAdmin, owned by the same role admin.
- Ruled out: the claimer's own signature goes through SignatureChecker, so that path is not affected.
- Ruled out: no function pays a claimer without the platform signature; no carry exists (totalCarryGenerated 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
