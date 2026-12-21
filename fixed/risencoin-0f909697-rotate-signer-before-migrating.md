---
id: risencoin-0f909697-rotate-signer-before-migrating
format: 2
title: 'RISENCoin: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No signer is set, so signed calls fail. If the owner sets one with real code, they fail too; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  name: RISENCoin
  code: verified
  code_url: https://etherscan.io/address/0x0f90969738c7a3088907c052cb96bd4d184a9fcf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb870065718919ac4f9572ffc4bde0b2516f4e723'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBOPSAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  file: RISENCoin.sol
  line: 435
  has: return ecrecover(sha, v, r, s) == BOPS;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  file: RISENCoin.sol
  line: 428
  has: function setBOPSAddress
  says: setBOPSAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-required
  source: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  file: RISENCoin.sol
  line: 434
  has: require(BOPS != address(0));
  says: verify, which every signed function calls, reverts while no signer is set
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer-unset
  storage: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  slot: 4
  is: 0
  says: The signer's slot (BOPS, the next slot after the owner's) is zero at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner-slot
  storage: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  slot: 3
  is: '0xb870065718919ac4f9572ffc4bde0b2516f4e723'
  says: Slot 3 holds the owner, so the signer declared next is slot 4
  for:
  - notes
- id: name-slot
  storage: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  slot: 18
  is: '0x524953454e00000000000000000000000000000000000000000000000000000a'
  says: The token name sits in slot 18, as the layout with the signer in slot 4 puts it
  for:
  - notes
- id: owner
  call: '0x0f90969738c7a3088907c052cb96bd4d184a9fcf'
  fn: owner()(address)
  is: '0xb870065718919ac4f9572ffc4bde0b2516f4e723'
  says: The owner can set the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xb870065718919ac4f9572ffc4bde0b2516f4e723'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-active
  nonce: '0xb870065718919ac4f9572ffc4bde0b2516f4e723'
  min: 1
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (RISENCoin.sol:435) compares ecrecover with stored BOPS, no 1271 selector in code; setBOPSAddress (line 428) lets the live EOA owner 0xb870\u2026 rotate it"
  claims: "7e7b2c271b2112c28fc26f2b1eb1dc74c0e487acbe9347dc01440354df4314df"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (RISENCoin.sol:434-435) requires stored BOPS, zero at slot 4; only setBOPSAddress (line 428, onlyOwner) writes it and the owner is a live EOA, so the path is dormant"
  claims: "a3a216519b18e764b8ceb25cd2153190d5e7e0fcd368619d6db560ea12a0ee10"
related: []
---

## What happens

RISENCoin's signed calls (biometric unlock, release of held transfers and approvals) need an ECDSA signature of a stored signer, which is unset, so each one fails. The owner can set it; then a signer with real code is refused, an EIP-7702 delegation still works, and the owner can replace it first.

## Evidence

- [verify](https://etherscan.io/address/0x0f90969738c7a3088907c052cb96bd4d184a9fcf#code) needs a signer to be set, then accepts only its ECDSA signature; the code never asks that account.
- [setBOPSAddress](https://etherscan.io/address/0x0f90969738c7a3088907c052cb96bd4d184a9fcf#code) sets or replaces the signer; only the owner can call it.
- No signer is set at the block; the owner is [0xb870…e723](https://etherscan.io/address/0xb870065718919ac4f9572ffc4bde0b2516f4e723), an account without code.

## Reviewer notes

### Mechanism

verify (RISENCoin.sol, line 433) recovers a signer on line 435 and tests it on line 435 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setBOPSAddress (RISENCoin.sol, line 428) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: verify (line 434) requires a signer and the signer's storage slot (4, after the owner in slot 3) is zero, so bioUnlock, releaseTransfer and releaseApprove all revert. The owner, an account without code that has sent transactions, can set one with setBOPSAddress (line 428); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no signer is set, so every signed call reverts, and that the owner can set one; migration notice and rating stand.
