---
id: distributor-f7585a7b-rotate-signer-before-migrating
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
  address: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x0c11a11ff46f4c501d1600de071716d685444094'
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
- id: user-sc
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  lines:
  - 336
  - 339
  has: '&& !SignatureChecker.isValidSignatureNow(user.signer, digest, claimSignatureUser)'
  says: the claimer's own signature goes through SignatureChecker
  for:
  - what
- id: signer-count
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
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
- id: role-admin
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eng-manager
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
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
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7000000000000000000000000028fbfa68243f58edc39bf6d2200059d97448cc3f'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can revoke the current signer
  for:
  - notes
- id: proxyadmin
  call: '0xc0b89eb84c95e3396cb4fa940b6fcc91ae6aa5dd'
  fn: owner()(address)
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: the same account owns the ProxyAdmin
  for:
  - notes
- id: enabled
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: sender0
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3393b614fdaec48ee087c0f875bae922948527d65ead7ea5a74c50acb0bfc8ad'
  - 0
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  says: the platform sender is the same account as the signer
  for:
  - evidence-3
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 375
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  for:
  - whose
- id: carry-platform
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 487
  has: token.safeTransfer(platformReceiver, amount);
  says: the platform's carry is paid from the same balance
  for:
  - notes
- id: default-admin
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: the same account holds DEFAULT_ADMIN_ROLE
  for:
  - notes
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
- id: forced
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off, so claimers sign too
  for:
  - what
- id: carry-platform-unsigned
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  line: 475
  has: function withdrawCarryPlatform(uint256 amount) external onlyRole(PLATFORM_CARRY_WITHDRAWER_ROLE) {
  says: the platform's carry is withdrawn by role, with no signature
  for:
  - notes
- id: carry-zero
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - evidence-3
  - whose
- id: token
  call: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  fn: token()(address)
  is: '0x66fD8de541c0594b4DccdFc13Bf3a390E50d3Afd'
  says: the distributed token is TURTLE
  for:
  - evidence-3
- id: tbal
  call: '0x66fd8de541c0594b4dccdfc13bf3a390e50d3afd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  is: 210283146934377100508500
  says: the proxy holds 210,283 TURTLE
  for:
  - evidence-3
  - whose
- id: tbal-old
  call: '0x66fd8de541c0594b4dccdfc13bf3a390e50d3afd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  at: 26000000
  is: 126520860330679528464750
  says: it held less at block 26,000,000, so it has been used since
  for:
  - evidence-3
- id: impl
  storage: '0xf7585a7b7d87677f5b27984e503a870189a3b24c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the same implementation
  for:
  - notes
- id: s-nonce
  nonce: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  is: 13165
  says: the platform signer has nonce 13,165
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 and 451-454 ECDSA-recover the platform signer and require SIGNER_ROLE; one code-less holder, role admin can grant a new one."
  claims: "462e2fce025644c8054b432221de0546813522929a3f1e5030e658b1d2abcb81"
related: []
---

## What happens

Claims and carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0xf7585a7b7d87677f5b27984e503a870189a3b24c) holds about 210,283 TURTLE; no carry has built up, and only the platform sender may submit claims.

## Reviewer notes

### Mechanism

claim and withdrawCarry are gated by isEnabled and, in platform-sender-only mode, by PLATFORM_SENDER_ROLE. _release checks the claimer through OpenZeppelin SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts, and every claim and carry withdrawal fails. ENG_MANAGER_ROLE administers SIGNER_ROLE and is held by a live account without code. Same implementation as the filed Distributor card, but this proxy distributes TURTLE and holds its own balance.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, so that path is not affected.
- Ruled out: no function pays a claimer without the platform signature; withdrawCarryPlatform is by role and no carry exists.
- Ruled out: the other copies are not read here; the filed card covers 0xc736a9e9 (same signer and admin).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
