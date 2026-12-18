---
id: distributor-0f96275a-rotate-signer-before-migrating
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
  address: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x5bfdb33685cce1b4b163135eaea4a004a3615591'
value:
  usd: 1384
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
- id: impl
  storage: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the Distributor implementation whose source is cited
  for:
  - evidence-1
- id: signer-count
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: 1
  says: SIGNER_ROLE has exactly one holder here
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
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
- id: role-admin
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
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
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: getRoleMember(bytes32,uint256)(address)
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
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
  - notes
- id: grant
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enabled
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: forced
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off, so claimers sign too
  for:
  - what
- id: token
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the distributed token is USDC
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  is: 1384795846
  says: the proxy holds 1,384.80 USDC
  args:
  - '0x0f96275a31a804758365412d2104bf34c0c29d56'
  for:
  - evidence-3
  - whose
- id: usdc-before
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f96275a31a804758365412d2104bf34c0c29d56'
  is: 1502529251
  at: 26000000
  says: it held 1,502.53 USDC at block 26,000,000, so its balance moves
  for:
  - evidence-3
- id: carry-zero
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x0f96275a31a804758365412d2104bf34c0c29d56'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - evidence-3
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  line: 375
  for:
  - whose
- id: user-sc
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: '&& !SignatureChecker.isValidSignatureNow(user.signer, digest, claimSignatureUser)'
  says: the claimer's own signature goes through SignatureChecker
  lines:
  - 336
  - 339
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 and 451-454 recover the platform signature with ECDSA and require SIGNER_ROLE; one signer without code, admin can grant a new one."
  claims: "0005344b95c2ff1c118ec73ae539040c7e6aead5039c81f963e6f90b695b713c"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x0f96275a31a804758365412d2104bf34c0c29d56) holds about 1,385 USDC of claimers' unclaimed shares, moving since block 26,000,000; no carry has built up.

## Reviewer notes

### Mechanism

Same implementation as the parent card (EIP-1967 slot read here). claim and withdrawCarry are gated by isEnabled and, in platform-sender-only mode, the sender role. _release checks the claimer through OpenZeppelin SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing and ECDSA.recover reverts. SIGNER_ROLE's admin is ENG_MANAGER_ROLE, held by a live account without code that can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, which asks a claimer with code through ERC-1271, so it is not affected (lines 336-339).
- Ruled out: same signer and role admin as the parent card at 0xc736a9e9, but this proxy has its own ProxyAdmin 0x5bfdb336…5615 whose owner is the same role admin; balance and state here are read at this address.
- Ruled out: no direct path pays a claimer without the platform signature (parent card's reading of the same code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
