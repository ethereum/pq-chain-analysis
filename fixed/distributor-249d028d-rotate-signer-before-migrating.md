---
id: distributor-249d028d-rotate-signer-before-migrating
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
  address: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x5d20ee7bf0fdd51fbff84bed56571519bdc8e5f9'
value:
  usd: 4329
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
  says: claims recover the platform signature with plain ECDSA
  line: 344
  has: address signerPlatform = ECDSA.recover(digest, claimSignaturePlatform);
  for:
  - evidence-1
  - justification
  - what
- id: plat-role
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  says: a claim reverts unless the recovered address holds SIGNER_ROLE
  lines:
  - 345
  - 347
  has: revert UnauthorizedPlatformSigner(signerPlatform);
  for:
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: the proxy runs the verified Distributor implementation
  for:
  - notes
- id: signer-count
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: getRoleMemberCount(bytes32)(uint256)
  says: SIGNER_ROLE has one holder
  is: 1
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: getRoleMember(bytes32,uint256)(address)
  says: the platform signer is 0x28fbfa68…cc3f
  is: '0x28fbfa68243f58edc39bf6d2200059d97448cc3f'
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
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: getRoleAdmin(bytes32)(bytes32)
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - action
  - justification
  - what
- id: eng-manager
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: getRoleMember(bytes32,uint256)(address)
  says: 0xa90621a8…ef70 holds ENG_MANAGER_ROLE
  is: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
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
- id: m-nonce
  nonce: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 322
  says: the role admin has nonce 322, a live key
  for:
  - action
- id: grant
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: isEnabled()(bool)
  says: claims are enabled
  is: true
  for:
  - evidence-3
- id: forced
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: isForcedDistributionModeEnabled()(bool)
  says: forced distribution mode is off, so claimers sign too
  is: false
  for:
  - what
- id: carry-zero
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: totalCarryGenerated()(uint256)
  says: no carry has been generated
  is: 0
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: carryWithdrawablePlatform()(uint256)
  says: the platform has no carry to withdraw
  is: 0
  for:
  - evidence-3
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  says: the proxy holds 4,330.23 USDC
  is: 4330231293
  args:
  - '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  for:
  - evidence-3
  - what
  - whose
- id: usdc-a
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  says: same balance at block 26,200,000
  is: 4330231293
  args:
  - '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  at: 26200000
  for:
  - what
- id: usdc-b
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  says: same balance at block 26,300,000
  is: 4330231293
  args:
  - '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  at: 26300000
  for:
  - what
- id: token
  call: '0x249d028d7f7263b3104bd660ea19d80a003135d6'
  fn: token()(address)
  says: the distributed token is USDC
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  for:
  - notes
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  says: claims pay the claimer's receiver from the balance
  line: 375
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 recovers the platform signature with ECDSA and requires SIGNER_ROLE, no ERC-1271 path; the one signer has no code and the role admin can grant a new one."
  claims: "ba42f944fe671e99185c21d7157a28cb5de68cae7877511f73e7fed0ad68a8a2"
related: []
---

## What happens

Claims need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE, beside the claimer's own. Its one signer has no real code; if it takes some, claims revert until a new signer is granted. Its 4,330 USDC has not moved since block 26,200,000.

## Evidence

- [_release](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x249d028d7f7263b3104bd660ea19d80a003135d6) holds 4,330 USDC of claimers' unclaimed shares; no carry has built up.

## Reviewer notes

### Mechanism

Same implementation as the filed Distributor card (impl slot read). _release (Distributor.sol ~336-347) checks the claimer through SignatureChecker, then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE. Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts. SIGNER_ROLE is administered by ENG_MANAGER_ROLE, held by a live key without code that can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker (ERC-1271 fallback), not affected
- Ruled out: no direct path pays a claimer without the platform signature
- Ruled out: platform carry is zero at the block, so no carry withdrawal is at stake
- Ruled out: the USDC balance is unchanged at blocks 26,200,000, 26,300,000 and 26,438,999: idle, but enabled and a live admin could keep it running

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
