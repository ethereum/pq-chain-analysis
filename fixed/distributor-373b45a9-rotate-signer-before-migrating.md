---
id: distributor-373b45a9-rotate-signer-before-migrating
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
  address: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code
  proxy_of: '0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  copies: 47
  family: 5d883d1a53af7a3a8827d29f6f10b767
  upgradeable: 'yes'
  admin: '0x2c6fab0e644156c3f452b8ea9a19aac144e5f0cb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key from 0xa90621a8…ef70 before the current signer's account takes real code.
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
- id: impl
  storage: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000941dbbc4375af5bc885c4ea3c8fc9781d29e409e'
  says: this proxy runs the same implementation as the filed Distributor
  for:
  - notes
- id: signer-count
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: getRoleMemberCount(bytes32)(uint256)
  is: 1
  says: SIGNER_ROLE has one holder here
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - evidence-2
  - justification
  - what
- id: signer0
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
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
  says: the platform signer has nonce 13,165, a live key
  for:
  - notes
- id: role-admin
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: getRoleAdmin(bytes32)(bytes32)
  is: '0x63d8e56f0160910d57b83f54cac0b3871607c2529985aa50e353236389f5acca'
  says: ENG_MANAGER_ROLE administers SIGNER_ROLE
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  for:
  - action
  - justification
  - what
- id: eng-manager
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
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
- id: m-nonce
  nonce: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 322
  says: the role admin has nonce 322, a live key
  for:
  - notes
- id: grant
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa90621a807ff25499a275efa914dbaea62a4ef70'
  is: 0x
  says: the role admin can grant SIGNER_ROLE to a new key
  for:
  - action
  - justification
  - what
- id: enabled
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: isEnabled()(bool)
  is: true
  says: claims and carry withdrawals are enabled
  for:
  - evidence-3
- id: sender-only
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: isPlatformSenderOnlyMode()(bool)
  is: true
  says: only a platform sender may submit claims
  for:
  - evidence-3
- id: forced
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: isForcedDistributionModeEnabled()(bool)
  is: false
  says: forced distribution mode is off, so claimers sign too
  for:
  - what
- id: token
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: token()(address)
  is: '0x4647e1fE715c9e23959022C2416C71867F5a6E80'
  says: this deployment distributes wOCT, not USDC
  for:
  - evidence-3
  - what
- id: tname
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: name()(string)
  is: Wrapped OCT
  says: the token is Wrapped OCT
  for:
  - what
- id: tbal
  call: '0x4647e1fe715c9e23959022c2416c71867f5a6e80'
  fn: balanceOf(address)(uint256)
  is: 781362369500
  says: the proxy holds 781,362.37 wOCT (6 decimals)
  args:
  - '0x373b45a954d69d361f36ce92885285cfe458c12a'
  for:
  - evidence-3
  - what
- id: carry-zero
  call: '0x373b45a954d69d361f36ce92885285cfe458c12a'
  fn: totalCarryGenerated()(uint256)
  is: 0
  says: no carry has been generated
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
  note: "tools/verify_card.py, another model, from --prepare: Distributor.sol:344-347 and 451-454 recover the platform signer with plain ECDSA and require SIGNER_ROLE; one signer without code, role admin live; no other card covers this address."
  claims: "36d6a8da44a836d3c4ad772a510db2996b12731e2b3680b14b2c7e64511e5bc2"
related: []
---

## What happens

Claims and deal-lead carry withdrawals need a platform signature, recovered with ECDSA and required to hold SIGNER_ROLE. If the one signer's account takes real code, both revert until a new signer is granted; an EIP-7702 delegation keeps working. It holds about 781,362 wOCT.

## Evidence

- [claim and carry withdrawal](https://etherscan.io/address/0x941dbbc4375af5bc885c4ea3c8fc9781d29e409e#code) recover the platform signature with ECDSA and require SIGNER_ROLE; no ERC-1271 path.
- SIGNER_ROLE has one holder, [0x28fbfa68…cc3f](https://etherscan.io/address/0x28fbfa68243f58edc39bf6d2200059d97448cc3f), an account without code; 0xa90621a8…ef70 holds the role that grants it.
- The [proxy](https://etherscan.io/address/0x373b45a954d69d361f36ce92885285cfe458c12a) holds about 781,362 wOCT, claims are enabled, and only the platform sender may submit them.

## Reviewer notes

### Mechanism

Same implementation as the filed Distributor (impl slot check). _release builds the EIP-712 digest, checks the claimer through SignatureChecker (ECDSA first, then ERC-1271; skipped in forced mode), then recovers the platform signature with ECDSA.recover (line 344) and reverts unless the address holds SIGNER_ROLE (345-347); withdrawCarry does the same (451-454). Under EIP-8151 a signer with real code recovers nothing, so ECDSA.recover reverts. SIGNER_ROLE's admin is ENG_MANAGER_ROLE, held by one live account without code, which can grant a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: the claimer's signature goes through SignatureChecker, which asks a claimer with real code through ERC-1271: not affected.
- Ruled out: this address differs from the parent: it distributes wOCT (not USDC), holds 781,362 wOCT, signer and role admin are the same accounts. Whose money the balance is: not read, so whose is empty.
- Ruled out: no function pays a claimer without the platform signature; carry withdrawal by role (withdrawCarryPlatform) needs none.
- Ruled out: use in the last 90 days not read (no log or trace reads); the contract is enabled and holds a balance.
- Ruled out: copies: the parent card and its sibling copies are separate findings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
