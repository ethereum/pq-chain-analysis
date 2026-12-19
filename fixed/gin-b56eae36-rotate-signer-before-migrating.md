---
id: gin-b56eae36-rotate-signer-before-migrating
format: 2
title: 'Gin: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb56eae36fc86513807d2fcb53c4434fc58582c26'
  name: Gin
  code: verified
  code_url: https://etherscan.io/address/0xc8539c470a6ce64b9ab959d946551cee042fdcec#code
  proxy_of: '0xc8539c470a6ce64b9ab959d946551cee042fdcec'
  copies: 2
  family: 0eb285a9b3cb0fb2194896219390d4bf
  upgradeable: 'yes'
  admin: '0x512079c5f778dfca2f9e6ed9390ac9a71aea7b21'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use permitSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xc8539c470a6ce64b9ab959d946551cee042fdcec'
  file: Gin.sol
  line: 695
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: checkNSignatures recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc8539c470a6ce64b9ab959d946551cee042fdcec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc8539c470a6ce64b9ab959d946551cee042fdcec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc8539c470a6ce64b9ab959d946551cee042fdcec'
  file: Gin.sol
  line: 697
  has: require(currentOwner > lastOwner && mintSigners[currentOwner] == true, "SIG_CHECK_FAILED");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc8539c470a6ce64b9ab959d946551cee042fdcec'
  file: Gin.sol
  line: 880
  has: function permitSigner
  says: permitSigner changes who may sign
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Gin.sol:695/697 recover and test against mintSigners, no 1271 selector in code, permitSigner (line 880) is onlyOwner and the owner 0xbeef\u2026 is a live EOA; contract not paused."
  claims: "9eda2c2e58d111f5521566b04f10795caf4baecf1813a20023d92b2261688ace"
related: []
---

## What happens

Gin checks an ECDSA signature in checkNSignatures and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. permitSigner changes who may sign.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xc8539c470a6ce64b9ab959d946551cee042fdcec#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [permitSigner](https://etherscan.io/address/0xc8539c470a6ce64b9ab959d946551cee042fdcec#code) changes who may sign (through _addMintSigner); only the owner can call it.

## Reviewer notes

### Mechanism

checkNSignatures (Gin.sol, line 679) recovers a signer on line 695 and tests it on line 697 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _addMintSigner (Gin.sol, line 610) writes it, called by permitSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
