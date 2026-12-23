---
id: artifacts-98c450e8-rotate-signer-before-migrating
format: 2
title: 'Artifacts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98c450e8b9d4d7839a70d8891a6e331e30f0f610'
  name: Artifacts
  code: verified
  code_url: https://etherscan.io/address/0x98c450e8b9d4d7839a70d8891a6e331e30f0f610#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ffbe5a6854377a25b4836eb8371e3d863008925'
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
  source: '0x98c450e8b9d4d7839a70d8891a6e331e30f0f610'
  file: contract.sol
  line: 79
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x98c450e8b9d4d7839a70d8891a6e331e30f0f610'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x98c450e8b9d4d7839a70d8891a6e331e30f0f610'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x98c450e8b9d4d7839a70d8891a6e331e30f0f610'
  file: contract.sol
  line: 101
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (contract.sol:79) compares the ECDSA-recovered address to stored _signer with no 1271 selector; setSigner (line 101) is callable by the live EOA owner 0x7ffb\u20268925."
  claims: "e75944c0a7d0cf0098e4c8cdd4be32b437e707c05df47b2413caaa3e56a5273f"
related: []
---

## What happens

Artifacts checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x98c450e8b9d4d7839a70d8891a6e331e30f0f610#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x98c450e8b9d4d7839a70d8891a6e331e30f0f610#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verify (contract.sol, line 78) recovers a signer on line 79 and tests it on line 79 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contract.sol, line 101) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
