---
id: distributor-c736a9e9-rotate-signer-before-migrating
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
  address: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0xc0b89eb84c95e3396cb4fa940b6fcc91ae6aa5dd'
value:
  usd: 534
  whose: users
  basis: held
activity:
  txs_90d: 10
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
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
- id: s-nonce
  nonce: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  is: 13165
  says: the platform signer has nonce 13,165
  for:
  - notes
- id: role-admin
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  - 0
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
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
- id: m-nonce
  nonce: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 322
  says: the role admin has nonce 322, a live key
  for:
  - notes
- id: grant
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: sender0
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3393b614fdaec48ee087c0f875bae922948527d65ead7ea5a74c50acb0bfc8ad'
  - 0
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  says: the platform sender is the same account as the signer
  for:
  - evidence-3
- id: token
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the distributed token is USDC
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  is: 533962097
  says: the proxy holds 533.96 USDC
  for:
  - evidence-3
  - whose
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
- id: copy-signer
  call: '0xe44fc87cb2a6de79daef05008e42d18591b32e50'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
  is: true
  says: the same signer holds SIGNER_ROLE at the richest copy
  for:
  - notes
- id: copy-impl
  storage: '0xe44fc87cb2a6de79daef05008e42d18591b32e50'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: the richest copy runs the same implementation
  for:
  - notes
- id: default-admin
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6'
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
- who: r-c736a9e9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: no carry exists at the block (totalCarryGenerated 0, carryWithdrawablePlatform 0); the
    533.96 USDC is all claimers'' undistributed share, so whose should be ''users'', not ''mixed''. The carry-platform
    check cites withdrawCarryPlatform, an exit that needs no platform signature.; evidence-3: ''holds about 534
    USDC for claims and carry'' should be ''holds about 534 USDC of claimers'' unclaimed share; no carry has accrued''.;
    what-1: ''carry withdrawals'' need a platform signature only for deal-lead car (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Distributor proxy (impl 0x941d...409e; 47 copies, richest 0xe44f...2e50 left to review.rows copies).
    Claims and deal-lead carry withdrawals need a platform signature recovered by plain ECDSA and held by SIGNER_ROLE
    (one holder 0x28fb...cc3f, no code); a migrated signer makes them revert; the claimer''s own signature goes
    through SignatureChecker. The role admin 0xa906...ef70 (live) can grant/revoke. 533.96 USDC of claimers'' unclaimed
    shares, no carry (whose users). Re-rated LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected to whose ''mixed''
    and two wording points; the reader corrected whose, what-1, evidence-3 and the mechanism with the refuter''s
    checks and resubmitted ACCEPTED.'
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE, beside the claimer's own. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0xc736a9e9c71cbe6b7eb7404131a6a98394795ca6) holds about 534 USDC of claimers' unclaimed shares; no carry has built up, and only the platform sender may submit claims.

## Reviewer notes

### Mechanism

claim (Distributor.sol 291-304) and withdrawCarry (422-470) are gated by isEnabled and, in platform-sender-only mode, by PLATFORM_SENDER_ROLE (796-801). _release builds the EIP-712 digest, checks the claimer through OpenZeppelin SignatureChecker (ECDSA, then ERC-1271 with the full signature; skipped in forced distribution mode), then recovers the platform signature with ECDSA.recover (line 344) and reverts UnauthorizedPlatformSigner unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts and every claim and deal-lead carry withdrawal fails. SIGNER_ROLE's admin is ENG_MANAGER_ROLE (initialize line 221; getRoleAdmin reads it at the block), held by 0xa90621a807ff25499a275efa914dbaea62a4ef70, an account without code with nonce 322, which also holds DEFAULT_ADMIN_ROLE and owns the ProxyAdmin. grantRole and revokeRole for SIGNER_ROLE succeed from it at the block. The single signer 0x28fbfa68243f58edc39bf6d2200059d97448cc3f (no code, nonce 13,165) is also the only PLATFORM_SENDER_ROLE holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature: it goes through SignatureChecker, which asks a claimer with code through ERC-1271 with the full signature, so that path is not affected.
- Ruled out: the family replay 0xdf91e8e0f348610bbb04012180bf8428bfc125d43432a4c27477ef99d54f6ae8: its signer 0x377adc4f8375606d2b2384b77ce5296dcfd32831 is the claimer named in the call (sent by the platform signer to copy 0xf5fe6bd37308623f74d15a1dd3b833110506792a), and the test code does not answer ERC-1271, so its revert is not this card's platform check; not cited.
- Ruled out: a signature others relied on (rated issue): the platform signs each claim for the call that uses it; nobody acts on it before the on-chain check.
- Ruled out: a direct path to the same act: no function pays a claimer without the platform signature; RECOVER_TOKENS_ROLE has no holder, though the default admin could grant it and call recoverTokens.
- Ruled out: the filed format-1 card distributor-c736a9e9-rotate-signer-before-migrating rates this LOW; a key holder that must move its own account to real code makes it a migration notice, INFORMATIONAL. Its note that the default admin was not identified is settled: 0xa90621a8…ef70 holds it.
- Ruled out: copies: the richest copy 0xe44fc87cb2a6de79daef05008e42d18591b32e50 (about $14.3k) runs the same implementation and the same signer holds SIGNER_ROLE there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
