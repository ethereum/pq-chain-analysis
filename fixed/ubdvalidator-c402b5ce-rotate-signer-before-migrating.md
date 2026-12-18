---
id: ubdvalidator-c402b5ce-rotate-signer-before-migrating
format: 2
title: 'UBDValidator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc402b5ce7649ae76f15d0e08986c46aee6d1b009'
  name: UBDValidator
  code: verified
  code_url: https://etherscan.io/address/0xc402b5ce7649ae76f15d0e08986c46aee6d1b009#code
  copies: 1
  admin: '0x263a171d7854c7afb0e6b27489d90b01322a703e'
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
  source: '0xc402b5ce7649ae76f15d0e08986c46aee6d1b009'
  file: UBDValidator.sol
  line: 368
  has: if (_recoverSigner(message, signature) != signer) { revert BadSignature(); }
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc402b5ce7649ae76f15d0e08986c46aee6d1b009'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc402b5ce7649ae76f15d0e08986c46aee6d1b009'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc402b5ce7649ae76f15d0e08986c46aee6d1b009'
  file: UBDValidator.sol
  line: 377
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc402b5ce7649ae76f15d0e08986c46aee6d1b009'
  fn: signer()(address)
  is: '0x263a171d7854c7afb0e6b27489d90b01322a703e'
  says: The signer it keeps in storage is 0x263a171d7854c7afb0e6b27489d90b01322a703e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x263a171d7854c7afb0e6b27489d90b01322a703e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimReward checks ecrecover against stored signer (UBDValidator.sol:368), no 1271; setSigner (377) is onlyOwner; owner and signer is code-less 0x263a\u2026703e at the block"
  claims: "7b3f2e346939816b7a41c2ffb14e19786901e75a8f6d6ea0ed0daf2573187c13"
related: []
---

## What happens

UBDValidator accepts a call to claimReward only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claimReward](https://etherscan.io/address/0xc402b5ce7649ae76f15d0e08986c46aee6d1b009#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xc402b5ce7649ae76f15d0e08986c46aee6d1b009#code) changes the signer; only the owner can call it.
- The signer at the block is [0x263a…703e](https://etherscan.io/address/0x263a171d7854c7afb0e6b27489d90b01322a703e), an account without code.

## Reviewer notes

### Mechanism

claimReward (UBDValidator.sol, line 363) recovers a signer on line 368 and tests it on line 368 against the signer it keeps in storage (signer() returns 0x263a171d7854c7afb0e6b27489d90b01322a703e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (UBDValidator.sol, line 377) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
