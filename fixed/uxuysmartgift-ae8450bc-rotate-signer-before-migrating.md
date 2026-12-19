---
id: uxuysmartgift-ae8450bc-rotate-signer-before-migrating
format: 2
title: 'UxuySmartGift: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae8450bc98bd054963507255bc3c9647e52ff3df'
  name: UxuySmartGift
  code: verified
  code_url: https://etherscan.io/address/0xae8450bc98bd054963507255bc3c9647e52ff3df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8096a3437af2b9fb3db553f4f3dd9febce8bf21d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xae8450bc98bd054963507255bc3c9647e52ff3df'
  file: project:/contracts/UxuySmartGift.sol
  line: 95
  has: require(admin == ECDSA.recover(messageHash, adminSignature), "Invalid admin signature");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xae8450bc98bd054963507255bc3c9647e52ff3df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xae8450bc98bd054963507255bc3c9647e52ff3df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xae8450bc98bd054963507255bc3c9647e52ff3df'
  file: project:/contracts/UxuySmartGift.sol
  line: 176
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xae8450bc98bd054963507255bc3c9647e52ff3df'
  fn: admin()(address)
  is: '0xb7f889eef99cc1f508e97e5b98f79af0b2d0a872'
  says: The signer it keeps in storage is 0xb7f889eef99cc1f508e97e5b98f79af0b2d0a872 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb7f889eef99cc1f508e97e5b98f79af0b2d0a872'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (line 95) accepts only an ECDSA signature from stored admin 0xb7f8\u2026a872, which has no code; owner-only setAdmin (line 176) can replace it; owner 0x8096 has no code and a nonce of 47, so it is live"
  claims: "43e53d0214652c10c03116220a2b0f6844b4bb2c037f5ec8016cc15f815d854f"
related: []
---

## What happens

UxuySmartGift accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdmin changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xae8450bc98bd054963507255bc3c9647e52ff3df#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdmin](https://etherscan.io/address/0xae8450bc98bd054963507255bc3c9647e52ff3df#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb7f8…a872](https://etherscan.io/address/0xb7f889eef99cc1f508e97e5b98f79af0b2d0a872), an account without code.

## Reviewer notes

### Mechanism

claim (project:/contracts/UxuySmartGift.sol, line 79) recovers a signer on line 95 and tests it on line 95 against the signer it keeps in storage (admin() returns 0xb7f889eef99cc1f508e97e5b98f79af0b2d0a872). Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (project:/contracts/UxuySmartGift.sol, line 176) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
