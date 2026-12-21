---
id: raini721functionsv3-416de360-rotate-signer-before-migrating
format: 2
title: 'Raini721FunctionsV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x416de360946ecabb4665781cae3417a1d0c90690'
  name: Raini721FunctionsV3
  code: verified
  code_url: https://etherscan.io/address/0x416de360946ecabb4665781cae3417a1d0c90690#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifierAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x416de360946ecabb4665781cae3417a1d0c90690'
  file: contracts/tokens/Raini721Functions.sol
  line: 206
  has: address signer = ECDSA.recover(_hash.toEthSignedMessageHash(), sig);
  says: checkSigniture recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x416de360946ecabb4665781cae3417a1d0c90690'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x416de360946ecabb4665781cae3417a1d0c90690'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x416de360946ecabb4665781cae3417a1d0c90690'
  file: contracts/tokens/Raini721Functions.sol
  line: 207
  has: return signer == verifier;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x416de360946ecabb4665781cae3417a1d0c90690'
  file: contracts/tokens/Raini721Functions.sol
  line: 123
  has: function setVerifierAddress
  says: setVerifierAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x416de360946ecabb4665781cae3417a1d0c90690'
  fn: verifier()(address)
  is: '0xc50256c57445776054d3780286b650e83157f0ce'
  says: The signer it keeps in storage is 0xc50256c57445776054d3780286b650e83157f0ce at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc50256c57445776054d3780286b650e83157f0ce'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkSigniture (line 206-207) recovers with ECDSA and compares to stored verifier 0xc502\u2026f0ce (no code); setVerifierAddress is onlyOwner and DEFAULT_ADMIN_ROLE is held by a live EOA."
  claims: "19cc0d273e8da6cb21a1e941eb66debae8564a01539540816ff31700a70a37b6"
related: []
---

## What happens

Raini721FunctionsV3 checks an ECDSA signature in checkSigniture and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifierAddress changes the signer.

## Evidence

- [checkSigniture](https://etherscan.io/address/0x416de360946ecabb4665781cae3417a1d0c90690#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifierAddress](https://etherscan.io/address/0x416de360946ecabb4665781cae3417a1d0c90690#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc502…f0ce](https://etherscan.io/address/0xc50256c57445776054d3780286b650e83157f0ce), an account without code.

## Reviewer notes

### Mechanism

checkSigniture (contracts/tokens/Raini721Functions.sol, line 204) recovers a signer on line 206 and tests it on line 207 against the signer it keeps in storage (verifier() returns 0xc50256c57445776054d3780286b650e83157f0ce). Neither isValidSignature selector is in the code, so that account is never asked. setVerifierAddress (contracts/tokens/Raini721Functions.sol, line 123) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
