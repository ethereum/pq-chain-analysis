---
id: distributor-63aa3fc7-rotate-signer-before-migrating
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
  address: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0xfb5d19432f1922ea65ffdb587216473dfdfe0779'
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
- id: impl-slot
  storage: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the Distributor implementation the filed card is about
  for:
  - notes
- id: signer-count
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has exactly one holder
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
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
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  for:
  - evidence-2
  - justification
- id: eng-manager
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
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
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: forced
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off
  for:
  - what
- id: token
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: token()(address)
  is: '0x2ee7097bfdd98fce2ac08a1896038a7cd9aaed81'
  says: the distributed token is GAIA
  for:
  - notes
- id: gaia
  call: '0x2ee7097bfdd98fce2ac08a1896038a7cd9aaed81'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  is: 1508793078606826087710433
  says: the proxy holds about 1.5 million GAIA
  for:
  - evidence-3
- id: carry-zero
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
  for:
  - evidence-3
  - whose
- id: platform-carry-zero
  call: '0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f'
  fn: carryWithdrawablePlatform()(uint256)
  is: 0
  says: the platform has no carry to withdraw
  for:
  - whose
- id: claim-pay
  source: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  file: src/distributor/v3/Distributor.sol
  has: token.safeTransfer(claimData.receiver, claimData.amount - amountCarry);
  says: claims pay the claimer's receiver from the balance
  line: 375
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol 344-347 and 451-452 recover the platform signature with plain ECDSA and need SIGNER_ROLE; ERC-1271 is used only for the claimer's signature; one EOA signer."
  claims: "3e29bdf394f3465e574b917e4dddcd0c1a939080f2d7f4d006f5a67f355ed5fd"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working.

## Evidence

- [claim code](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recovers the platform signature with ECDSA and requires SIGNER_ROLE; it has no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 can grant it.
- The [proxy](https://etherscan.io/address/0x63aa3fc7d88c6f5b0ca7e0447de346727351b11f) holds about 1.5 million GAIA; no carry has built up, and claims are enabled.

## Reviewer notes

### Mechanism

claim and withdrawCarry recover the platform signature with ECDSA.recover (Distributor.sol 344, 451) and revert unless the address holds SIGNER_ROLE (345-347, 452). Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts. SIGNER_ROLE's admin is ENG_MANAGER_ROLE, held by one live key without code, which can grant a new signer. This proxy runs the same implementation as the filed Distributor card, with the same signer and role admin, but a different token (GAIA).

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's own signature goes through SignatureChecker, which asks a claimer with code through ERC-1271, so it is not affected.
- Ruled out: no function pays a claimer without the platform signature; the filed Distributor card for 0xc736a9e9… covers the same code with USDC.
- Ruled out: whether claims were made in the last 90 days is not read here; the card states only the balance and state at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
