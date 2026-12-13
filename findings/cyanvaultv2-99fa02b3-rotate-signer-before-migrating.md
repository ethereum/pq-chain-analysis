---
id: cyanvaultv2-99fa02b3-rotate-signer-before-migrating
format: 2
title: 'CyanVaultV2: replace the signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and an admin can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99fa02b3a88758e0a748406847a4a1cae2841f3b'
  name: CyanVaultV2
  code: verified
  code_url: https://etherscan.io/address/0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd#code
  proxy_of: '0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd'
  copies: 10
  family: dc6228849d2f53d6f3cb270f42355a36
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 279273
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateCyanSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd'
  file: contracts/main/CyanVaultV2.sol
  line: 530
  has: require(signedHash.recover(info.signature) == cyanSigner, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd'
  file: contracts/main/CyanVaultV2.sol
  line: 511
  has: function updateCyanSigner(address signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: updateCyanSigner changes the signer and needs the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x99fa02b3a88758e0a748406847a4a1cae2841f3b'
  slot: '0x13c'
  is: '0x00000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae9300'
  says: this proxy stores the signer 0x4477332a...ae93 (slot 316, after one flag byte)
  for:
  - action
  - what
- id: signer-code
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the stored signer has no code
  for:
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x99fa02b3a88758e0a748406847a4a1cae2841f3b'
  is: '279343761387'
  says: the vault holds 279,343.76 USDC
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 530 requires recover(...)==cyanSigner, no ERC-1271 selector in the implementation, updateCyanSigner (line 511, admin) rotates it; signer has no code. Fits PQ-17."
  claims: "3bc2c73e74e01d9be28d7244dd38bda67f2f734251e62e73a6141b2efe061009"
related: []
---

## What happens

CyanVaultV2 holds 279,343 USDC and checks an ECDSA signature against one stored signer before an auto-liquidation. If the signer's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The signer has no code today; an admin role holder can replace it.

## Evidence

- [verifyAutoLiquidationSignature](https://etherscan.io/address/0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd#code) recovers the signature with ECDSA and compares it to the stored signer; the code never asks that account.
- [updateCyanSigner](https://etherscan.io/address/0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd#code) changes the signer; only a holder of the admin role can call it.

## Reviewer notes

### Mechanism

autoLiquidatePlan (CYAN_ROLE, not paused) calls verifyAutoLiquidationSignature, which recovers the signer of the plan data on line 530 and requires it to equal cyanSigner, a private variable stored at byte offset 1 of slot 316 of this proxy. Neither ERC-1271 selector is in the implementation, so that account is never asked. updateCyanSigner (DEFAULT_ADMIN_ROLE) rewrites it. Under EIP-8151 a recovery for an account with real code returns nothing, so its signatures would be refused. The proxy runs the same implementation as the parent card's proxy and holds its own signer (the same address, read here) and its own USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the implementation and the recovery line has no such branch.
- Ruled out: who holds the admin role: roles are set by events; not read here, the card says only that a role holder can replace the signer.
- Ruled out: whether the signer has signed recently: not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
