---
id: templecashback-72e9fa8e-rotate-signer-before-migrating
format: 2
title: 'TempleCashback: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72'
  name: TempleCashback
  code: verified
  code_url: https://etherscan.io/address/0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72#code
  copies: 1
  admin: '0x4d6175d58c5aceef30f546c0d5a557effa53a950'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72'
  file: contracts/TempleCashback.sol
  line: 49
  has: return verifier == hash.recover(signature);
  says: _matchVerifier recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72'
  file: contracts/TempleCashback.sol
  line: 32
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72'
  fn: verifier()(address)
  is: '0x56308ae1fd1a70c46b246af4c0dcd855bd87d7a7'
  says: The signer it keeps in storage is 0x56308ae1fd1a70c46b246af4c0dcd855bd87d7a7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x56308ae1fd1a70c46b246af4c0dcd855bd87d7a7'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _matchVerifier (TempleCashback.sol:49) recovers and compares to stored verifier with no 1271 path; onlyOwner setVerifier (line 32) rotates it; verifier 0x5630\u2026d7a7 has no code."
  claims: "d1a25fc4dd8e93056fc4d9ff6270b510fcfed29cfd970f5879d4206c820740ca"
related: []
---

## What happens

TempleCashback checks an ECDSA signature in _matchVerifier and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifier changes the signer.

## Evidence

- [_matchVerifier](https://etherscan.io/address/0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0x72e9fa8ed38ddbda4b044e95a206edaa509fdf72#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5630…d7a7](https://etherscan.io/address/0x56308ae1fd1a70c46b246af4c0dcd855bd87d7a7), an account without code.

## Reviewer notes

### Mechanism

_matchVerifier (contracts/TempleCashback.sol, line 44) recovers a signer on line 49 and tests it on line 49 against the signer it keeps in storage (verifier() returns 0x56308ae1fd1a70c46b246af4c0dcd855bd87d7a7). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/TempleCashback.sol, line 32) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
