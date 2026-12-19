---
id: claim-e1d8eced-rotate-signer-before-migrating
format: 2
title: 'Claim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are disabled. If the owner opens them, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca2bc4be0723fae4d3673a08a20402bd1fff851f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTxnSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  file: contracts/Claim.sol
  line: 240
  has: address std = getSigner(signature, digestHash);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  file: contracts/Claim.sol
  line: 241
  has: if (std == _txnSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  file: contracts/Claim.sol
  line: 79
  has: function setTxnSigner
  says: setTxnSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  file: 'contracts/Claim.sol'
  line: 141
  has: 'require(_claimEnabled, "Claim not enabled");'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  fn: 'status()(bool,bool,uint64,uint64)'
  is:
  - false
  - false
  - 0
  - 0
  says: 'At the block status() shows claims disabled and the window unset (0, 0)'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  file: 'contracts/Claim.sol'
  lines:
  - 83
  - 84
  has: 'function setClaimEnabled(bool b) public onlyOwner {'
  says: 'The owner can open them with setClaimEnabled'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15'
  fn: 'owner()(address)'
  is: '0xca2bc4be0723fae4d3673a08a20402bd1fff851f'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (Claim.sol:240-246) checks ecrecover only against the stored _txnSigner (slot 3 set). The live EOA owner can replace it with setTxnSigner (line 79). The bytecode has no 1271 path."
  claims: "aebd59999bc73ad09cc86ff6c688f9e86b609d6d40b462a957ab1613e76fe3c8"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: claim, the signed entry, reverts unless this guard holds; At the block status() shows claims disabled and the window unset (0, 0); The owner can open them with setClaimEnabled; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "28c0659ea5884b293f138c30f6169dd0bdcb0a8d4832ba1e7e47731015973373"
related: []
---

## What happens

Claim checks the signer's ECDSA signature for signed claims, but claims are disabled and no window is set. The owner can open them; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTxnSigner and setClaimEnabled](https://etherscan.io/address/0xe1d8ecede9859aaf0d0f92e3d64b98d1b0802d15#code) change the signer and enable claims and set a window; only the owner can call them.

## Reviewer notes

### Mechanism

verifySignature (contracts/Claim.sol, line 235) recovers a signer on line 240 and tests it on line 241 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setTxnSigner (contracts/Claim.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() shows _claimEnabled false and the window unset, so claim, the signed entry, reverts at line 141. The owner, an account without code that has sent transactions, can open it with setClaimEnabled (line 83) and setClaimWindow (line 87); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
