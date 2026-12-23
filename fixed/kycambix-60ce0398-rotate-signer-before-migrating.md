---
id: kycambix-60ce0398-rotate-signer-before-migrating
format: 2
title: 'KycAmbix: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60ce0398993d6d03f6c274782a1dbd871550c201'
  name: KycAmbix
  code: verified
  code_url: https://etherscan.io/address/0x60ce0398993d6d03f6c274782a1dbd871550c201#code
  copies: 1
  upgradeable: 'no'
  admin: '0x420029e64f849aa3de300d2ad86075ad32f01680'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x60ce0398993d6d03f6c274782a1dbd871550c201'
  file: KycAmbix.sol
  line: 267
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: _isValidDataHash recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x60ce0398993d6d03f6c274782a1dbd871550c201'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x60ce0398993d6d03f6c274782a1dbd871550c201'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x60ce0398993d6d03f6c274782a1dbd871550c201'
  file: KycAmbix.sol
  line: 269
  has: return signer != address(0) && isSigner(signer);
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x60ce0398993d6d03f6c274782a1dbd871550c201'
  file: KycAmbix.sol
  line: 70
  has: function addSigner
  says: addSigner changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isValidDataHash recovers with ECDSA and checks isSigner (KycAmbix.sol:267-269), no 1271 selector; signer 0x4200\u20261680 is a live EOA that can call addSigner."
  claims: "25f96cde67785e577081b5c16c95d8ba53471847b5928b8f7e349cc744dde72d"
related: []
---

## What happens

KycAmbix checks an ECDSA signature in _isValidDataHash and accepts only an address in the signer set it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addSigner changes who may sign.

## Evidence

- [_isValidDataHash](https://etherscan.io/address/0x60ce0398993d6d03f6c274782a1dbd871550c201#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [addSigner](https://etherscan.io/address/0x60ce0398993d6d03f6c274782a1dbd871550c201#code) changes who may sign (through _addSigner).

## Reviewer notes

### Mechanism

_isValidDataHash (KycAmbix.sol, line 266) recovers a signer on line 267 and tests it on line 269 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _addSigner (KycAmbix.sol, line 78) writes it, called by addSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
