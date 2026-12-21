---
id: distributor-1a170e3b-rotate-signer-before-migrating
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
  address: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x3a63da3371ca19ad20a69e3e9fbb296660832f5f'
value:
  usd: 13831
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
  - whose
- id: signer-count
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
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
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  for:
  - action
  - evidence-2
- id: eng-manager
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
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
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  is: 13834784445
  says: the proxy holds 13,834.78 USDC
  for:
  - evidence-3
  - whose
- id: carry-zero
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - whose
- id: platform-carry-zero
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - whose
- id: claimed-old
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  fn: totalClaimed()(uint256)
  at: 26000000
  is: 255948200979
  says: total claimed was 255,948 USDC at block 26,000,000
  for:
  - evidence-3
- id: claimed-now
  call: '0x1a170e3bbc7d930677bb7a77f9979032fefebb25'
  fn: totalClaimed()(uint256)
  is: 257588854940
  says: total claimed is 257,588 USDC at the block, so claims were paid since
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 recovers the platform signature with ECDSA and requires SIGNER_ROLE; the single holder has no code and the role admin can grant a new one."
  claims: "7376a18a77df3e8f4f0f222048130e4fa754500c0622022abf497803c3168a2d"
related: []
---

## What happens

Claims need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE, beside the claimer's own. If the one signer's account takes real code, claims revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [_release](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x1a170e3bbc7d930677bb7a77f9979032fefebb25) holds about 13,835 USDC; its claimed total grew since block 26,000,000, so it is in use.

## Reviewer notes

### Mechanism

claim (Distributor.sol 291-304) builds the EIP-712 digest, checks the claimer through OpenZeppelin SignatureChecker (skipped in forced distribution mode, which is off), then recovers the platform signature with ECDSA.recover (line 344) and reverts UnauthorizedPlatformSigner unless it holds SIGNER_ROLE (345-347). withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts. ENG_MANAGER_ROLE administers SIGNER_ROLE and has one live holder. This proxy runs the same implementation as the parent card and has the same signer, role admin and proxy admin owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, which asks a claimer with code through ERC-1271.
- Ruled out: a direct path to the same act: claims need the platform signature; withdrawCarryPlatform pays carry by role, and no carry exists here.
- Ruled out: other copies: each is its own card; this card reads this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
