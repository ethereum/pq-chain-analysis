---
id: distributor-8f472e0b-rotate-signer-before-migrating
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
  address: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x661ba624a14c4457202349524792dca220aea4c1'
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
- id: zero-sig
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is marked invalid
  lines:
  - 143
  - 144
  for:
  - what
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
- id: oz-version
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  has: OpenZeppelin Contracts (last updated v5.0.0)
  says: the library is OpenZeppelin 5.0.0
  line: 2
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
- id: setrole-admin
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: _setRoleAdmin(SIGNER_ROLE, ENG_MANAGER_ROLE);
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  line: 221
  for:
  - notes
- id: impl
  storage: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the implementation whose source is cited
  for:
  - notes
- id: signer-count
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: 1
  says: SIGNER_ROLE has one holder
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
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
  says: the platform signer has nonce 13,165
  for:
  - notes
- id: role-admin
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: getRoleAdmin(bytes32)(bytes32)
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE here
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eng-manager
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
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
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: token
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: token()(address)
  is: '0x4647e1fE715c9e23959022C2416C71867F5a6E80'
  says: the distributed token is wOCT
  for:
  - evidence-3
- id: bal-now
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: balanceOf(address)(uint256)
  is: 1299705181858
  says: the proxy holds 1,299,705.18 wOCT
  args:
  - '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  for:
  - evidence-3
  - whose
- id: bal-before
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: balanceOf(address)(uint256)
  is: 1563540774860
  says: the proxy held 1,563,540.77 wOCT at block 25,800,000, so its balance has moved
  args:
  - '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  at: 25800000
  for:
  - evidence-3
- id: enabled
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: forced
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off, so claimers sign too
  for:
  - what
- id: carry-zero
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x8f472e0b54517f7fbf2af310393a30ed01094cfe'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol 344-347 and 451-454 recover the platform signature with ECDSA and require SIGNER_ROLE; the one holder has no code and ENG_MANAGER_ROLE can grant a new one"
  claims: "1130ce1878c2b042e51204142a703fcb3c0fe96a3ed7730ded60fa63b7738156"
related: []
---

## What happens

Claims and carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE, beside the claimer's own. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [claim and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; there is no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x8f472e0b54517f7fbf2af310393a30ed01094cfe) holds about 1.3 million wOCT, and its balance has moved since block 25,800,000; no carry has built up.

## Reviewer notes

### Mechanism

claim (Distributor.sol 291-304) and withdrawCarry (422-470) run behind isEnabled and, in platform-sender-only mode, a sender role. _release checks the claimer through OpenZeppelin 5.0.0 SignatureChecker (ECDSA first, then ERC-1271; skipped in forced distribution mode), then recovers the platform signature with ECDSA.recover (344) and reverts unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts, and every claim fails. SIGNER_ROLE's admin is ENG_MANAGER_ROLE (221), held by one live account that also holds DEFAULT_ADMIN_ROLE, so a new signer can be granted first. This address: same implementation as the parent card's proxy; same signer and role admin; token wOCT, not USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: claimer signature: SignatureChecker asks a claimer with real code through ERC-1271, so that path is not affected (336-339).
- Ruled out: direct path to the same act: claim needs the platform signature; withdrawCarryPlatform (475) is role-gated, with no carry here.
- Ruled out: a signature others relied on: the platform signs each claim for the call that uses it.
- Ruled out: other copies (47 run this code): this card is about this address only; its token and balance differ from the parent's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
