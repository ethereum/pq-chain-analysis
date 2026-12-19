---
id: distributor-ece1b80e-rotate-signer-before-migrating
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
  address: '0xece1b80e5faa070af612c39a5470c342969273ce'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x85039c0d7c2ca611be211dabd69d282b57851a30'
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
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  line: 375
  for:
  - whose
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
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: 1
  says: SIGNER_ROLE has exactly one holder
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - evidence-2
  - what
- id: signer0
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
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
- id: role-admin
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: getRoleAdmin(bytes32)(bytes32)
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eng-manager
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
  for:
  - action
  - evidence-2
  - justification
- id: m-code
  code: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: empty
  says: the role admin is an account without code
  for:
  - action
- id: grant
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: token
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: token()(address)
  is: '0x5a9610919f5e81183823a2be4bd1beb2b4da2a20'
  says: the distributed token is APR
  for:
  - evidence-3
- id: apr
  call: '0x5a9610919f5e81183823a2be4bd1beb2b4da2a20'
  fn: balanceOf(address)(uint256)
  is: 325494671008533634965945
  says: the proxy holds about 325,494 APR
  args:
  - '0xece1b80e5faa070af612c39a5470c342969273ce'
  for:
  - evidence-3
- id: carry-zero
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0xece1b80e5faa070af612c39a5470c342969273ce'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 and 451-452 recover the platform signature with ECDSA and require SIGNER_ROLE; one codeless signer, and ENG_MANAGER can grant a new one."
  claims: "ddd7a2bd2e06b2704994c89a68b437216e8b3a194de3045bcc039dd23f2b1557"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and held by SIGNER_ROLE. If the one signer's account takes real code, they revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0xece1b80e5faa070af612c39a5470c342969273ce) holds about 325,494 APR; claims and carry withdrawals are enabled and no carry has built up.

## Reviewer notes

### Mechanism

Same implementation as the parent card's Distributor (EIP-1967 slot reads 0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e). _release recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-452). Under EIP-8151 a signer with real code recovers nothing and ECDSA.recover reverts. SIGNER_ROLE is administered by ENG_MANAGER_ROLE, held by a live account that also owns the ProxyAdmin. This copy has its own token (APR, not USDC), but the same single signer as the parent.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's own signature goes through SignatureChecker (ECDSA, then ERC-1271), so a claimer with code is not affected (lines 336-339).
- Ruled out: a direct path to the same act: the platform's carry is withdrawn by role with no signature, but no carry exists here.
- Ruled out: other copies of this code: each is its own row; this one was read alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
