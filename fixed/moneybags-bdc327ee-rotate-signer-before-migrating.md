---
id: moneybags-bdc327ee-rotate-signer-before-migrating
format: 2
title: 'MoneyBags: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is closed. If the owner reopens a coupon phase, a signer with real code breaks them; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  name: MoneyBags
  code: verified
  code_url: https://etherscan.io/address/0xbdc327eee4e54779a3337ee18da164e5755e78e6#code
  copies: 2
  family: 77734f448c5e36f4bf0fa778f552d61a
  upgradeable: 'no'
  admin: '0xa46f04cdb4930e95c5ec01cf3ceb750296672449'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  file: MoneyBags.sol
  line: 329
  has: address signer = ecrecover(_digest, _coupon.v, _coupon.r, _coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  file: MoneyBags.sol
  line: 330
  has: 'require(signer != address(0), ''ECDSA: Invalid signature'');'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  file: MoneyBags.sol
  line: 103
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phase-condition
  source: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  file: MoneyBags.sol
  line: 118
  has: 'require(mintingPhase > 0, "Error: Minting Closed");'
  says: The coupon branch of mint, the only caller of _isVerifiedCoupon, runs only in phase 1 or 2; phase 0 is closed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-closed
  storage: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  slot: 20
  is: '0x0000000000000000000000000000000000000000000000000000000001010000'
  says: mintingPhase, the low two bytes of slot 20, is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-setter
  source: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  file: MoneyBags.sol
  lines:
  - 292
  - 293
  has: 'function selectMintingPhase(uint16 phase) external onlyOwner { mintingPhase = phase;'
  says: The owner can set the phase back to 1 or 2
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xbdc327eee4e54779a3337ee18da164e5755e78e6'
  fn: owner()(address)
  is: '0xa46f04cdb4930e95c5ec01cf3ceb750296672449'
  says: The owner can reopen the coupon phases and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xa46f04cdb4930e95c5ec01cf3ceb750296672449'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xa46f04cdb4930e95c5ec01cf3ceb750296672449'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isVerifiedCoupon (MoneyBags.sol:329-331) compares ecrecover to adminSigner, no 1271; mintingPhase (low 2 bytes of slot 20) is 0; owner can selectMintingPhase and setAdminSigner"
  claims: "a981ca32bcfa8c2533c5a79d127b6ff93f14c15c79df03a274baa1d11286e866"
related: []
---

## What happens

MoneyBags' coupon mint, its only signed path, is closed: the minting phase is 0. The owner can reopen phase 1 or 2; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xbdc327eee4e54779a3337ee18da164e5755e78e6#code) checks a coupon in phases 1 and 2 with an ECDSA signature against the stored signer; phase 0 is closed.
- [selectMintingPhase and setAdminSigner](https://etherscan.io/address/0xbdc327eee4e54779a3337ee18da164e5755e78e6#code) set the phase and replace the signer; only the owner can call them.
- The phase is 0; the owner is [0xa46f…2449](https://etherscan.io/address/0xa46f04cdb4930e95c5ec01cf3ceb750296672449), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (MoneyBags.sol, line 324) recovers a signer on line 329 and tests it on line 330 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (MoneyBags.sol, line 103) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintingPhase (low two bytes of slot 20) is 0 and mint (line 118) needs a phase above 0; phase 3 skips the coupon and is the public sale on other terms (3 per address). The owner, an account without code with nonce 230, can set phase 1 or 2 with selectMintingPhase (line 292); the path is not closed for good. totalSupply() is 311, under the 5,555 cap.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed minting phase 0 and the owner's selectMintingPhase that reopens it; migration notice and rating stand.
