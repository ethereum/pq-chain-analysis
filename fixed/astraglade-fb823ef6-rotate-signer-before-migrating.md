---
id: astraglade-fb823ef6-rotate-signer-before-migrating
format: 2
title: 'Astraglade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb823ef60e00f8b151dbc2907bcf0a8f66476702'
  name: Astraglade
  code: verified
  code_url: https://etherscan.io/address/0xfb823ef60e00f8b151dbc2907bcf0a8f66476702#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2a841f4025159e5a845de3172384a7bca00ddde'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfb823ef60e00f8b151dbc2907bcf0a8f66476702'
  file: contracts/Astraglade.sol
  line: 71
  has: message.recover(mintingSignature) == mintSigner,
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfb823ef60e00f8b151dbc2907bcf0a8f66476702'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfb823ef60e00f8b151dbc2907bcf0a8f66476702'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfb823ef60e00f8b151dbc2907bcf0a8f66476702'
  file: contracts/Astraglade.sol
  line: 179
  has: function setMintingSigner
  says: setMintingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfb823ef60e00f8b151dbc2907bcf0a8f66476702'
  fn: mintSigner()(address)
  is: '0x181f8d7ac9bfcda272fc07419f1593874f0724cb'
  says: The signer it keeps in storage is 0x181f8d7ac9bfcda272fc07419f1593874f0724cb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x181f8d7ac9bfcda272fc07419f1593874f0724cb'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (Astraglade.sol:71) accepts only an ECDSA recovery equal to mintSigner, an EOA with no code; setMintingSigner (line 179) lets the live owner replace it, and there is no ERC-1271 path or owner mint."
  claims: "546676389d33588c31f34d7de20d553484bbb22a497f3a129a25013a9ee67362"
related: []
---

## What happens

Astraglade accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMintingSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xfb823ef60e00f8b151dbc2907bcf0a8f66476702#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintingSigner](https://etherscan.io/address/0xfb823ef60e00f8b151dbc2907bcf0a8f66476702#code) changes the signer; only the owner can call it.
- The signer at the block is [0x181f…24cb](https://etherscan.io/address/0x181f8d7ac9bfcda272fc07419f1593874f0724cb), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Astraglade.sol, line 63) recovers a signer on line 71 and tests it on line 71 against the signer it keeps in storage (mintSigner() returns 0x181f8d7ac9bfcda272fc07419f1593874f0724cb). Neither isValidSignature selector is in the code, so that account is never asked. setMintingSigner (contracts/Astraglade.sol, line 179) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
