---
id: cyanpaymentplanv1-844dc364-rotate-signer-before-migrating
format: 2
title: 'Cyan payment plans: replace the signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and an admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x844dc364d252a2bada2ec4932f25a86871da725c'
  name: CyanPaymentPlanV1
  code: verified
  code_url: https://etherscan.io/address/0x3141f23d0cbcac170faf7b216d800eed259de46b#code
  proxy_of: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateCyanSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  file: contracts/CyanPaymentPlanV1.sol
  line: 1060
  has: signedHash.recover(signature) == _cyanSigner,
  says: verifySignature recovers the signer with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: bnpl
  source: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 150
  - 171
  has: verifySignature(
  says: createBNPLPaymentPlan checks the signature first
  for:
  - what
- id: pawn
  source: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 386
  - 407
  has: verifySignature(
  says: createPAWNPaymentPlan checks the signature first
  for:
  - what
- id: setter
  source: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 1068
  - 1074
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: updateCyanSignerAddress replaces the signer and needs the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x844dc364d252a2bada2ec4932f25a86871da725c'
  slot: '0xca'
  is: '0x0000000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae93'
  says: the proxy stores signer 0x4477…ae93
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the stored signer has no code at the block
  for:
  - evidence-1
- id: admin-role
  call: '0x844dc364d252a2bada2ec4932f25a86871da725c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: true
  says: 0xdF57…e50C holds the default admin role through the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  nonce: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: 981
  says: the admin is an account that sends transactions (981 at the block)
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3141f23d0cbcac170faf7b216d800eed259de46b'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-844dc364, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cyan payment-plan proxy (row added for #2841), now on CyanPaymentPlanV1 0x3141f23d: opening a
    plan needs an ECDSA signature from the one stored Cyan signer, no ERC-1271 path. PQ-17 migration notice, re-rated
    LOW to INFORMATIONAL: it breaks only if that key''s account takes real code, and the admin (live, 981 transactions)
    can replace it with updateCyanSignerAddress. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (CyanPaymentPlanV1.sol:1060) requires recovery to _cyanSigner (slot 0xca, EOA); updateCyanSignerAddress (1068-1074) is admin-only and 0xdF57 holds that role"
  claims: "76af964fb5beceb4383898201f1d35ae964af5ec5c663459ad1a181428350931"
related: []
---

## What happens

This payment-plan contract opens a new buy-now-pay-later or pawn plan only with an ECDSA signature from the one signer it stores. If that signer's account takes real code, new plans are refused until an admin replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x3141f23d0cbcac170faf7b216d800eed259de46b#code) accepts only a signature that recovers to the stored signer, an account without real code.
- [updateCyanSignerAddress](https://etherscan.io/address/0x3141f23d0cbcac170faf7b216d800eed259de46b#code) replaces the signer; [0xdF57…e50C](https://etherscan.io/address/0xdf57686394c637e38c05e595df31c58d25d8e50c) holds the admin role.

## Reviewer notes

### Mechanism

The proxy delegates to CyanPaymentPlanV1 at 0x3141…46b. createBNPLPaymentPlan (line 150) and createPAWNPaymentPlan (line 386) call verifySignature (lines 1031-1063), which hashes the plan terms, recovers the signer with OpenZeppelin ECDSA and requires it to equal _cyanSigner (line 1060). Storage slot 202 of the proxy holds _cyanSigner = 0x4477…ae93 (slot 0 initialized flag, slots 1-200 OpenZeppelin gaps, roles and reentrancy status, 201 the service fee, 202 the signer). updateCyanSignerAddress (lines 1068-1074) writes a new non-zero signer and needs DEFAULT_ADMIN_ROLE, which 0xdF57…e50C holds at the block; that EOA (nonce 981) also owns the ProxyAdmin 0x8912…1374 that can upgrade the proxy. pay, payEarly, liquidate and the other plan functions take no signature, so existing plans keep running if the signer migrates.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a key that is unset or already a contract: slot 202 holds 0x4477…ae93, which has no code and nonce 0 (it signs off-chain only; presumed live).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA's ecrecover, which forwards all gas.
- Ruled out: a second recovery path: verifySignature is the only recovery in the implementation's sources.
- Ruled out: whose money: the proxy holds 0 ETH at the block, so whose is left empty; NFTs in a plan sit in Cyan's wrapped-NFT contracts, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
