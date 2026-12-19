---
id: rwatoken-0a197c71-rotate-signer-before-migrating
format: 2
title: 'RWAToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f'
  name: RWAToken
  code: verified
  code_url: https://etherscan.io/address/0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35e13b31e5e21b4ee80df3c288c503dc19d5ad09'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMinter before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f'
  file: contracts/RWAToken.sol
  line: 146
  has: return _hashMintData(mintData).recover(minterSignature) == minter;
  says: _verifyMinterSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f'
  file: contracts/RWAToken.sol
  line: 104
  has: function setMinter
  says: setMinter changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f'
  fn: minter()(address)
  is: '0x35e13b31e5e21b4ee80df3c288c503dc19d5ad09'
  says: The signer it keeps in storage is 0x35e13b31e5e21b4ee80df3c288c503dc19d5ad09 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x35e13b31e5e21b4ee80df3c288c503dc19d5ad09'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyMinterSig (RWAToken.sol:146) compares an ECDSA recovery with stored minter, no 1271 selector; setMinter (line 104) rotates it; minter 0x35e1\u2026ad09 has no code and is also owner."
  claims: "5a5cc03a84976e5a62671b92c1344b3f134b371e3044e5bad5b601e18db75166"
related: []
---

## What happens

RWAToken checks an ECDSA signature in _verifyMinterSig and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMinter changes the signer.

## Evidence

- [_verifyMinterSig](https://etherscan.io/address/0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMinter](https://etherscan.io/address/0x0a197c712fa4db935e6b70ec08fa3cea7792ac6f#code) changes the signer; only the owner can call it.
- The signer at the block is [0x35e1…ad09](https://etherscan.io/address/0x35e13b31e5e21b4ee80df3c288c503dc19d5ad09), an account without code.

## Reviewer notes

### Mechanism

_verifyMinterSig (contracts/RWAToken.sol, line 142) recovers a signer on line 146 and tests it on line 146 against the signer it keeps in storage (minter() returns 0x35e13b31e5e21b4ee80df3c288c503dc19d5ad09). Neither isValidSignature selector is in the code, so that account is never asked. setMinter (contracts/RWAToken.sol, line 104) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
