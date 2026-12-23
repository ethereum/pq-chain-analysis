---
id: distributor-767dee29-rotate-signer-before-migrating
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
  address: '0x767dee29948decb59c566842ce56694627e9e22b'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0xd7d2beb7dd534514e3d058a0e3b6c38a96177a94'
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
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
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
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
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
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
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
- id: grant
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: proxyadmin
  call: '0xd7d2beb7dd534514e3d058a0e3b6c38a96177a94'
  fn: owner()(address)
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  says: the same account that holds the admin role owns this proxy's ProxyAdmin
  for:
  - notes
- id: enabled
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: sender0
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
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
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off, so claimers sign too
  for:
  - what
- id: carry-zero
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - evidence-3
  - whose
- id: token
  call: '0x767dee29948decb59c566842ce56694627e9e22b'
  fn: token()(address)
  is: '0xfd36fa88bb3fea8d1264fc89d70723b6a2b56958'
  says: the distributed token is wXTM
  for:
  - what
- id: bal
  call: '0xfd36fa88bb3fea8d1264fc89d70723b6a2b56958'
  fn: balanceOf(address)(uint256)
  args:
  - '0x767dee29948decb59c566842ce56694627e9e22b'
  is: 4385964833555555555555555
  says: this proxy holds 4.39 million wXTM at the block
  for:
  - evidence-3
  - whose
- id: bal-before
  call: '0xfd36fa88bb3fea8d1264fc89d70723b6a2b56958'
  fn: balanceOf(address)(uint256)
  args:
  - '0x767dee29948decb59c566842ce56694627e9e22b'
  at: 26000000
  is: 0
  says: it held none at block 26,000,000, so it was funded after that
  for:
  - evidence-3
- id: impl
  storage: '0x767dee29948decb59c566842ce56694627e9e22b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the same implementation as the reviewed copy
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol 344-347 and 451-452 recover the platform signature with plain ECDSA and require SIGNER_ROLE; one code-less signer, role admin can grant a new one."
  claims: "713358c5b40f5fff8b12d835e453944fdbe04a2d7840a1c3805dccb54283cb34"
related: []
---

## What happens

Claims and carry withdrawals of this wXTM distributor need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If that one signer's account takes real code, both revert until the role admin grants a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_release and withdrawCarry](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 administers the role.
- The [proxy](https://etherscan.io/address/0x767dee29948decb59c566842ce56694627e9e22b) holds about 4.39 million wXTM, funded after block 26,000,000; no carry has built up, and only the platform sender may submit claims.

## Reviewer notes

### Mechanism

Same implementation as the reviewed distributor copy (c736a9e9). _release (Distributor.sol 336-347) checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE; withdrawCarry (451-454) does the same. Under EIP-8151 a signer with real code recovers nothing and ECDSA.recover reverts. The role admin (also default admin and ProxyAdmin owner here) can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, which asks a claimer with real code through ERC-1271: not affected.
- Ruled out: a direct path that pays without the platform signature: none seen; the platform's carry withdrawal needs a role but no signature, and no carry exists.
- Ruled out: other copies of this code (47): each has its own state; the parent card is c736a9e9.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
