---
id: wallstreetwolvesfounders-48c8ec81-rotate-signer-before-migrating
format: 2
title: 'WallStreetWolvesFounders: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is paused. If the owner opens the presale, a signer with real code stops it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  name: WallStreetWolvesFounders
  code: verified
  code_url: https://etherscan.io/address/0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  file: contracts/WallStreetWolvesFounders.sol
  line: 124
  has: address signerCheck = getAddressSigner( _tokenID.toString(), _quantity.toString(), _signature );
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  file: contracts/WallStreetWolvesFounders.sol
  line: 126
  has: if (signerCheck == signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  file: contracts/WallStreetWolvesFounders.sol
  line: 141
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  file: 'contracts/WallStreetWolvesFounders.sol'
  line: 88
  has: 'require( saleState != SaleState.paused, "mint: sale is paused" );'
  says: 'mint needs the sale not paused before the presale signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  fn: 'saleState()(uint8)'
  is: '0'
  says: 'saleState is 0, paused, at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  file: 'contracts/WallStreetWolvesFounders.sol'
  line: 118
  has: 'function setSaleState ( SaleState _newSaleState ) external onlyDelegates {'
  says: 'A delegate can set the sale state'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  fn: 'owner()(address)'
  is: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  min: 31
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: delegate
  call: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  fn: 'isDelegate(address)(bool)'
  from: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  is: 'true'
  args:
  - '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  says: 'The owner is a delegate'
  for:
  - what
  - evidence-2
  - notes
- id: enum
  source: '0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7'
  file: 'contracts/WallStreetWolvesFounders.sol'
  line: 34
  has: 'paused,'
  says: 'SaleState 0 is paused (paused, whale, presale, publicsale)'
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (line 123) recovers with ECDSA and compares the result to the stored signer (line 126), with no 1271 selector; owner-only setSigner (line 141) replaces it, and the owner is a live EOA."
  claims: "91f2f05ca0437fbab7cf14b2fb1eb6b6c692f8237d42164366d0b80cfb57f9bd"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: mint needs not paused (line 88), saleState paused; owner, a delegate without code, can setSaleState and setSigner (line 141)"
  claims: "6a7b2e0145de292db6989ec593d4f4dced662e6949471792bbdb870055351056"
related: []
---

## What happens

WallStreetWolvesFounders' presale mint is dormant: the sale is paused. The owner, a delegate, can set the presale; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7#code) needs the sale not paused, and in the presale checks an ECDSA signature against the stored signer.
- [setSaleState and setSigner](https://etherscan.io/address/0x48c8ec816f7789c2d4a517fca3d2fa33ac3cc1c7#code) reopen the presale and replace the signer; a delegate and the owner can call them.
- The sale is paused; the owner, a delegate, is [0xf319…5e6d](https://etherscan.io/address/0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/WallStreetWolvesFounders.sol, line 123) recovers a signer on line 124 and tests it on line 126 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/WallStreetWolvesFounders.sol, line 141) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState is 0 (paused) and mint (line 88) needs it otherwise. The owner, a delegate and an account without code that has sent transactions, can set the presale with setSaleState (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused sale and the delegates' setSaleState that reopens the presale; migration notice and rating stand.
