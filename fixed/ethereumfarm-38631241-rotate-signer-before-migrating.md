---
id: ethereumfarm-38631241-rotate-signer-before-migrating
format: 2
title: 'EthereumFarm: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56'
  name: EthereumFarm
  code: verified
  code_url: https://etherscan.io/address/0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2d5ad847db63df5434b9f148f37c8fe8173c03c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56'
  file: contracts/EthereumFarm.sol
  line: 61
  has: return validator != address(0) && validator == _hash.recover(_signature);
  says: _isSignedByValidator recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56'
  file: contracts/EthereumFarm.sol
  line: 34
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56'
  fn: validator()(address)
  is: '0x04d6e95c5bd4b1723618e54c743c0af29a3bb9dd'
  says: The signer it keeps in storage is 0x04d6e95c5bd4b1723618e54c743c0af29a3bb9dd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x04d6e95c5bd4b1723618e54c743c0af29a3bb9dd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At line 61 _isSignedByValidator compares ECDSA recover with the stored validator, which has no code. Owner-only setValidator (line 34) replaces it, the owner key is live and saleEnded is false."
  claims: "94b48d45f6d55c9a6099366fd098c66adaf0ded971a6fd21e6078d713fe3d2b7"
related: []
---

## What happens

EthereumFarm checks an ECDSA signature in _isSignedByValidator and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidator changes the signer.

## Evidence

- [_isSignedByValidator](https://etherscan.io/address/0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator](https://etherscan.io/address/0x386312412f9b4c75f9aabdb7f4eadf9dedbf6b56#code) changes the signer; only the owner can call it.
- The signer at the block is [0x04d6…b9dd](https://etherscan.io/address/0x04d6e95c5bd4b1723618e54c743c0af29a3bb9dd), an account without code.

## Reviewer notes

### Mechanism

_isSignedByValidator (contracts/EthereumFarm.sol, line 60) recovers a signer on line 61 and tests it on line 61 against the signer it keeps in storage (validator() returns 0x04d6e95c5bd4b1723618e54c743c0af29a3bb9dd). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (contracts/EthereumFarm.sol, line 34) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
