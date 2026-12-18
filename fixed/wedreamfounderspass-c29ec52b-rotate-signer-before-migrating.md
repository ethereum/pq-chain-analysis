---
id: wedreamfounderspass-c29ec52b-rotate-signer-before-migrating
format: 2
title: 'WeDreamFoundersPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  name: WeDreamFoundersPass
  code: verified
  code_url: https://etherscan.io/address/0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe50562edf5c906cac1d0f8795a99ee2af546ae15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  file: contracts/MintpassValidator.sol
  line: 34
  has: address signer = ECDSA.recover(digest, signature);
  says: validateMintpass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  file: contracts/MintpassValidator.sol
  line: 37
  has: signer == SIGNER_WALLET,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  file: contracts/WeDreamFoundersPass.sol
  line: 208
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6'
  fn: SIGNER_WALLET()(address)
  is: '0xbd90eeded7bf65a2dac572caa7772cda491658d1'
  says: The signer it keeps in storage is 0xbd90eeded7bf65a2dac572caa7772cda491658d1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbd90eeded7bf65a2dac572caa7772cda491658d1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateMintpass checks ECDSA.recover against stored SIGNER_WALLET (lines 34, 37), no 1271 selector; owner-only setSignerWallet (line 208) rotates it; signer 0xbd90\u202658d1 has no code."
  claims: "ba90635ef12b931c435df651356e74b826e516caeb334e2879d184974eed7b9a"
related: []
---

## What happens

WeDreamFoundersPass checks an ECDSA signature in validateMintpass and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerWallet changes the signer.

## Evidence

- [validateMintpass](https://etherscan.io/address/0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet](https://etherscan.io/address/0xc29ec52b74b27b2762ea26a4b352b0bd4008dbd6#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbd90…58d1](https://etherscan.io/address/0xbd90eeded7bf65a2dac572caa7772cda491658d1), an account without code.

## Reviewer notes

### Mechanism

validateMintpass (contracts/MintpassValidator.sol, line 28) recovers a signer on line 34 and tests it on line 37 against the signer it keeps in storage (SIGNER_WALLET() returns 0xbd90eeded7bf65a2dac572caa7772cda491658d1). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/WeDreamFoundersPass.sol, line 208) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
