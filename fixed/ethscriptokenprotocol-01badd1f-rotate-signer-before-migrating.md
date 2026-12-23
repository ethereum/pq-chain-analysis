---
id: ethscriptokenprotocol-01badd1f-rotate-signer-before-migrating
format: 2
title: 'EthscripTokenProtocol: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01badd1fe14c0976bc0a608ef8b9fda4fce53226'
  name: EthscripTokenProtocol
  code: verified
  code_url: https://etherscan.io/address/0x01badd1fe14c0976bc0a608ef8b9fda4fce53226#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6d0bbddf0ebe16e2096696c913cc86341b7a22e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorized_signer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x01badd1fe14c0976bc0a608ef8b9fda4fce53226'
  file: EthscripTokenProtocol.sol
  line: 1747
  has: address signer = ECDSA.recover(messageHash, _signature);
  says: ethscripToToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x01badd1fe14c0976bc0a608ef8b9fda4fce53226'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x01badd1fe14c0976bc0a608ef8b9fda4fce53226'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x01badd1fe14c0976bc0a608ef8b9fda4fce53226'
  file: EthscripTokenProtocol.sol
  line: 1748
  has: 'require(signer == authorized_signer,"Error: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x01badd1fe14c0976bc0a608ef8b9fda4fce53226'
  file: EthscripTokenProtocol.sol
  line: 1550
  has: function setAuthorized_signer
  says: setAuthorized_signer changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ethscripToToken recovers with ECDSA (line 1747) and must match authorized_signer (1748); no 1271 selector; owner-only setAuthorized_signer (1550) rotates it, and the owner is a live EOA"
  claims: "858d55c53969fd8f43d05319fbedb7bb8cfedf91d1f1f283a908a0fa5ebe76ed"
related: []
---

## What happens

EthscripTokenProtocol accepts a call to ethscripToToken only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorized_signer changes the signer.

## Evidence

- [ethscripToToken](https://etherscan.io/address/0x01badd1fe14c0976bc0a608ef8b9fda4fce53226#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorized_signer](https://etherscan.io/address/0x01badd1fe14c0976bc0a608ef8b9fda4fce53226#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

ethscripToToken (EthscripTokenProtocol.sol, line 1744) recovers a signer on line 1747 and tests it on line 1748 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAuthorized_signer (EthscripTokenProtocol.sol, line 1550) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
