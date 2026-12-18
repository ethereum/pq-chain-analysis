---
id: distributor-5f3b07d5-rotate-signer-before-migrating
format: 2
title: Distributor claims stop if its platform signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the platform signer's account takes real code; the role's admin can grant a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x41f1036f58e1682ae96dc672a5fac8be443b328a'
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
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE has exactly one holder
  is: 1
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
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
  says: the platform signer's account has no code at the block
  is: empty
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eng-manager
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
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
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: the role admin can grant SIGNER_ROLE to a new key
  is: 0x
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  fn: isEnabled()(bool)
  says: claims and carry withdrawals are enabled
  is: true
  for:
  - evidence-3
- id: token
  call: '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  fn: token()(address)
  says: the distributed token is APR
  is: '0x5a9610919f5e81183823a2be4bd1beb2b4da2a20'
  for:
  - evidence-3
- id: bal
  call: '0x5a9610919f5e81183823a2be4bd1beb2b4da2a20'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f3b07d56e11d0519b76817fee51611fa2fbfebd'
  says: the proxy holds 368,177 APR
  is: 368177448198795124868380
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344 and 451 recover the platform signature with plain ECDSA and require SIGNER_ROLE; one non-code holder; the role admin can grant another; no ERC-1271 path for it."
  claims: "48846def695532df9e31a8c10a3b15c5d376880824197e74904ddb30a6442e51"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; there is no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x5f3b07d56e11d0519b76817fee51611fa2fbfebd) holds about 368,177 APR tokens; claims are enabled.

## Reviewer notes

### Mechanism

_release (Distributor.sol 333-347) checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE; withdrawCarry does the same at 451-454. A signer with real code recovers nothing under EIP-8151, so ECDSA.recover reverts. SIGNER_ROLE is administered by ENG_MANAGER_ROLE, held by a live account without code that can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's own signature goes through SignatureChecker, so it is not affected.
- Ruled out: this proxy runs the same implementation as the parent card's contract, but holds the APR token, not USDC; its state is read here.
- Ruled out: no direct path pays a claimer without the platform signature was not established; not claimed.

### Questions

- Whose the 368,177 APR are (claimers' or the operator's) is not shown by a check; whose left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
