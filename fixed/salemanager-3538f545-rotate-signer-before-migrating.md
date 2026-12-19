---
id: salemanager-3538f545-rotate-signer-before-migrating
format: 2
title: 'SaleManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3538f545f4284254bffc505f483562a97251920c'
  name: SaleManager
  code: verified
  code_url: https://etherscan.io/address/0x3538f545f4284254bffc505f483562a97251920c#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3538f545f4284254bffc505f483562a97251920c'
  file: src/SaleManager.sol
  line: 113
  has: address recoveredAddress = ecrecover(ethSignedMessageHash, v, r, s);
  says: _verifyDepositSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3538f545f4284254bffc505f483562a97251920c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3538f545f4284254bffc505f483562a97251920c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3538f545f4284254bffc505f483562a97251920c'
  file: src/SaleManager.sol
  line: 115
  has: if (recoveredAddress == address(0) || recoveredAddress != oracle) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3538f545f4284254bffc505f483562a97251920c'
  file: src/SaleManager.sol
  line: 306
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3538f545f4284254bffc505f483562a97251920c'
  fn: oracle()(address)
  is: '0x654e9d4dea8a763a0d793cdd6522eba3e5354fc4'
  says: The signer it keeps in storage is 0x654e9d4dea8a763a0d793cdd6522eba3e5354fc4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x654e9d4dea8a763a0d793cdd6522eba3e5354fc4'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ecrecover at SaleManager.sol:113 must equal stored oracle (line 115), no 1271 selector, setOracle (line 306) rotates it, and oracle 0x654e\u20264fc4 has no code at the block."
  claims: "7d38dcd4e9292d8a1bb63c8fe3c40973f74a49b65c189ef3cb2bf4aa11c3e33d"
related: []
---

## What happens

SaleManager checks an ECDSA signature in _verifyDepositSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOracle changes the signer.

## Evidence

- [_verifyDepositSignature](https://etherscan.io/address/0x3538f545f4284254bffc505f483562a97251920c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle](https://etherscan.io/address/0x3538f545f4284254bffc505f483562a97251920c#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x654e…4fc4](https://etherscan.io/address/0x654e9d4dea8a763a0d793cdd6522eba3e5354fc4), an account without code.

## Reviewer notes

### Mechanism

_verifyDepositSignature (src/SaleManager.sol, line 97) recovers a signer on line 113 and tests it on line 115 against the signer it keeps in storage (oracle() returns 0x654e9d4dea8a763a0d793cdd6522eba3e5354fc4). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (src/SaleManager.sol, line 306) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
