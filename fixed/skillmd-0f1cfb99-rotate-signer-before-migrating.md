---
id: skillmd-0f1cfb99-rotate-signer-before-migrating
format: 2
title: 'SkillMD: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  name: SkillMD
  code: verified
  code_url: https://etherscan.io/address/0x0f1cfb995a4e9df455fd7011e5c449516edfc59b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f7be85061db552794175b50d8488f3aa230971d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  file: SkillMD.sol
  line: 117
  has: address recovered = ECDSA.recover(digest, signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  file: SkillMD.sol
  line: 118
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  file: SkillMD.sol
  line: 245
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0f1cfb995a4e9df455fd7011e5c449516edfc59b'
  fn: signer()(address)
  is: '0xff6bd3c0066e3c5f2ec4ad2db187697b2700f5d9'
  says: The signer it keeps in storage is 0xff6bd3c0066e3c5f2ec4ad2db187697b2700f5d9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xff6bd3c0066e3c5f2ec4ad2db187697b2700f5d9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (SkillMD.sol:117-118) accepts only an ECDSA recovery equal to the stored signer, with no ERC-1271 path; setSigner (l.245) replaces it; signer has no code; the owner holds a 7702 delegation, so it is live."
  claims: "f8bb0e62528ce37c41c9f7fa6f0dc2413a0ce7c9873b84e1dc48aa4194872281"
related: []
---

## What happens

SkillMD accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x0f1cfb995a4e9df455fd7011e5c449516edfc59b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0f1cfb995a4e9df455fd7011e5c449516edfc59b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xff6b…f5d9](https://etherscan.io/address/0xff6bd3c0066e3c5f2ec4ad2db187697b2700f5d9), an account without code.

## Reviewer notes

### Mechanism

mint (SkillMD.sol, line 102) recovers a signer on line 117 and tests it on line 118 against the signer it keeps in storage (signer() returns 0xff6bd3c0066e3c5f2ec4ad2db187697b2700f5d9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (SkillMD.sol, line 245) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
