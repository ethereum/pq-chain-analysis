---
id: teensformulasclaiming-f7427479-rotate-signer-before-migrating
format: 2
title: 'TeensFormulasClaiming: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  name: TeensFormulasClaiming
  code: verified
  code_url: https://etherscan.io/address/0xf74274798721d6dba1f4786ec010bf32e06b1b5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc683ec31e34dd330ce4c96c8becf2a02e54959f7'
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
  source: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  file: project:/contracts/TeensFormulasClaiming.sol
  line: 192
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  file: project:/contracts/TeensFormulasClaiming.sol
  line: 194
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  file: project:/contracts/TeensFormulasClaiming.sol
  line: 140
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf74274798721d6dba1f4786ec010bf32e06b1b5c'
  fn: secret()(address)
  is: '0x7c8f6808778ba76841d3700cada31206c438f49d'
  says: The signer it keeps in storage is 0x7c8f6808778ba76841d3700cada31206c438f49d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7c8f6808778ba76841d3700cada31206c438f49d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Source shows ecrecover (l.192) compared to stored secret (l.194), no 1271 selectors; onlyOwner setSigner (l.140) with a live EOA owner; secret() is a codeless account at the block."
  claims: "759c8e48ac179f1e3b5c8166d20502a8f453a0f707562b234569ccc3079252f1"
related: []
---

## What happens

TeensFormulasClaiming checks an ECDSA signature in _verifyHashSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0xf74274798721d6dba1f4786ec010bf32e06b1b5c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xf74274798721d6dba1f4786ec010bf32e06b1b5c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7c8f…f49d](https://etherscan.io/address/0x7c8f6808778ba76841d3700cada31206c438f49d), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (project:/contracts/TeensFormulasClaiming.sol, line 164) recovers a signer on line 192 and tests it on line 194 against the signer it keeps in storage (secret() returns 0x7c8f6808778ba76841d3700cada31206c438f49d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (project:/contracts/TeensFormulasClaiming.sol, line 140) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
