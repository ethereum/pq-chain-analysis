---
id: trade-0d24cfaf-rotate-signer-before-migrating
format: 2
title: 'Trade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d24cfaf9f384fee240c08044d5858d5eb38c736'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x0d24cfaf9f384fee240c08044d5858d5eb38c736#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf59789b1484276f77f0faec38d3a79317c895c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0d24cfaf9f384fee240c08044d5858d5eb38c736'
  file: contracts/Trade.sol
  line: 503
  has: signer == getSigner(hash, sign),
  says: verifyOwnerSign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d24cfaf9f384fee240c08044d5858d5eb38c736'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d24cfaf9f384fee240c08044d5858d5eb38c736'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0d24cfaf9f384fee240c08044d5858d5eb38c736'
  file: contracts/Trade.sol
  line: 247
  has: function transferSignerAddress
  says: transferSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0d24cfaf9f384fee240c08044d5858d5eb38c736'
  fn: signer()(address)
  is: '0xff5dc3d6adc658b40cd59034db66576974eff80d'
  says: The signer it keeps in storage is 0xff5dc3d6adc658b40cd59034db66576974eff80d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xff5dc3d6adc658b40cd59034db66576974eff80d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyOwnerSign (Trade.sol:503) compares ecrecover only to the stored signer, with no 1271 path. Signer 0xff5d\u2026f80d has no code and holds SIGNER_ROLE, so it can call transferSignerAddress."
  claims: "19a2b014b0ac7ccf0da50e6c9d3d3eccbec26a27fda13f000630509f5ea8647b"
related: []
---

## What happens

Trade checks an ECDSA signature in verifyOwnerSign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferSignerAddress changes the signer.

## Evidence

- [verifyOwnerSign](https://etherscan.io/address/0x0d24cfaf9f384fee240c08044d5858d5eb38c736#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [transferSignerAddress](https://etherscan.io/address/0x0d24cfaf9f384fee240c08044d5858d5eb38c736#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xff5d…f80d](https://etherscan.io/address/0xff5dc3d6adc658b40cd59034db66576974eff80d), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSign (contracts/Trade.sol, line 487) recovers a signer on line 503 and tests it on line 503 against the signer it keeps in storage (signer() returns 0xff5dc3d6adc658b40cd59034db66576974eff80d). Neither isValidSignature selector is in the code, so that account is never asked. transferSignerAddress (contracts/Trade.sol, line 247) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
