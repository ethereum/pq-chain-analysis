---
id: agwithdrawal-4fbec125-rotate-signer-before-migrating
format: 2
title: 'AGWithdrawal: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  name: AGWithdrawal
  code: verified
  code_url: https://etherscan.io/address/0x4fbec12578778fa61bc0ddf4b273c1d4b896b765#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e4a29b712a13b36209a01512bae6bb8d8db88cd'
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
  source: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  file: AGWithdrawal.sol
  line: 1437
  has: address signingAddress = ECDSA.recover(message, _signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  file: AGWithdrawal.sol
  line: 1438
  has: return (signingAddress == signer, dataHash);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  file: AGWithdrawal.sol
  line: 1451
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4fbec12578778fa61bc0ddf4b273c1d4b896b765'
  fn: signer()(address)
  is: '0x48382d65d80d6b8a7f8c0dea557f570f1ec0331d'
  says: The signer it keeps in storage is 0x48382d65d80d6b8a7f8c0dea557f570f1ec0331d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x48382d65d80d6b8a7f8c0dea557f570f1ec0331d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (AGWithdrawal.sol:1437-1438) checks ECDSA against stored signer, no 1271 path; owner-only setSigner (1451) with live EOA owner; signer 0x4838\u2026331d has no code."
  claims: "1f582cbd99cd7b2f1109a284a44b5f942e8acb1ed0d7c231873ff547b561e110"
related: []
---

## What happens

AGWithdrawal checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0x4fbec12578778fa61bc0ddf4b273c1d4b896b765#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x4fbec12578778fa61bc0ddf4b273c1d4b896b765#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4838…331d](https://etherscan.io/address/0x48382d65d80d6b8a7f8c0dea557f570f1ec0331d), an account without code.

## Reviewer notes

### Mechanism

validateSignature (AGWithdrawal.sol, line 1427) recovers a signer on line 1437 and tests it on line 1438 against the signer it keeps in storage (signer() returns 0x48382d65d80d6b8a7f8c0dea557f570f1ec0331d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (AGWithdrawal.sol, line 1451) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
