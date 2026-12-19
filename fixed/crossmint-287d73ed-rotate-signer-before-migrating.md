---
id: crossmint-287d73ed-rotate-signer-before-migrating
format: 2
title: 'CrossMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  name: CrossMint
  code: verified
  code_url: https://etherscan.io/address/0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecret before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  file: contracts/CrossMint.sol
  line: 342
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  file: contracts/CrossMint.sol
  line: 344
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  file: contracts/CrossMint.sol
  line: 275
  has: function setSecret
  says: setSecret changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd'
  fn: secret()(address)
  is: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  says: The signer it keeps in storage is 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The claims hold: line 342 recovers the signer with ecrecover, line 344 compares it with the stored secret, setSecret (line 275, onlyOwner) replaces it, and secret() is a codeless account at the block."
  claims: "36edab68e74495800ef263871958922943f250df5a329dd12d5f2c274df3cf71"
related: []
---

## What happens

CrossMint checks an ECDSA signature in _verifyHashSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSecret changes the signer.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSecret](https://etherscan.io/address/0x287d73eda8b2c89e12be8b71a13d25bc47f4d3fd#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc803…610f](https://etherscan.io/address/0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/CrossMint.sol, line 314) recovers a signer on line 342 and tests it on line 344 against the signer it keeps in storage (secret() returns 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f). Neither isValidSignature selector is in the code, so that account is never asked. setSecret (contracts/CrossMint.sol, line 275) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
