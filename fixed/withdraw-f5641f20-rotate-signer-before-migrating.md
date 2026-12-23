---
id: withdraw-f5641f20-rotate-signer-before-migrating
format: 2
title: 'Withdraw: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  name: Withdraw
  code: verified
  code_url: https://etherscan.io/address/0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x39d57bb0efd63e53a422a21b35961f91ed60a241'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  file: Withdraw.sol
  line: 412
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  file: Withdraw.sol
  line: 413
  has: require(signer == admin, "Can't process transactions not signed by contract admin.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  file: Withdraw.sol
  line: 402
  has: function updateAdmin
  says: updateAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb'
  fn: admin()(address)
  is: '0x39d57bb0efd63e53a422a21b35961f91ed60a241'
  says: The signer it keeps in storage is 0x39d57bb0efd63e53a422a21b35961f91ed60a241 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x39d57bb0efd63e53a422a21b35961f91ed60a241'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimTokens recovers with ECDSA and requires signer == admin (Withdraw.sol:412-413); updateAdmin (line 402) replaces it; admin() is a codeless account; no ERC-1271 selector is in the code."
  claims: "a3ee216b55cb77f0a8db8083dc3f94e240432967365ce8f79bad01578d78a6c4"
related: []
---

## What happens

Withdraw accepts a call to claimTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateAdmin changes the signer.

## Evidence

- [claimTokens](https://etherscan.io/address/0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateAdmin](https://etherscan.io/address/0xf5641f2055d6d2db77902a644d3a9fcab1eac7bb#code) changes the signer.
- The signer at the block is [0x39d5…a241](https://etherscan.io/address/0x39d57bb0efd63e53a422a21b35961f91ed60a241), an account without code.

## Reviewer notes

### Mechanism

claimTokens (Withdraw.sol, line 408) recovers a signer on line 412 and tests it on line 413 against the signer it keeps in storage (admin() returns 0x39d57bb0efd63e53a422a21b35961f91ed60a241). Neither isValidSignature selector is in the code, so that account is never asked. updateAdmin (Withdraw.sol, line 402) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
