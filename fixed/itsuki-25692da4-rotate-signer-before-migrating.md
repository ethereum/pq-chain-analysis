---
id: itsuki-25692da4-rotate-signer-before-migrating
format: 2
title: 'Itsuki: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No sale is active at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  name: Itsuki
  code: verified
  code_url: https://etherscan.io/address/0x25692da406889bf4db93f921063d9bc952bd01d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e4003d26ee66c57143d7693386954881bcf01c0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Replace the signer with SetSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  file: contracts/Itsuki.sol
  line: 106
  has: recoverSigner(hash, signature) == signerAddress,
  says: getNFT recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  file: contracts/Itsuki.sol
  line: 205
  has: function SetSignerAddress
  says: SetSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x95e85283ef094097b1b1638074594ba234c0dd5d'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  file: 'Itsuki.sol'
  line: 103
  has: 'require(allowlistSaleActive || publicSaleActive, "not ready for sale");'
  says: 'getNFT reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  fn: 'allowlistSaleActive()(bool)'
  is: false
  says: 'allowlistSaleActive at the block: getNFT is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  file: 'Itsuki.sol'
  lines: [189, 190]
  has: 'function setallowlistSale(bool _state) external onlyOwner { allowlistSaleActive = _state;'
  says: 'the owner can turn one on with setallowlistSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  fn: 'owner()(address)'
  is: '0x6e4003d26ee66c57143d7693386954881bcf01c0'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x25692da406889bf4db93f921063d9bc952bd01d0'
  fn: 'publicSaleActive()(bool)'
  is: false
  says: 'the public sale is off'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getNFT is shut at the block (allowlistSaleActive() read; Itsuki.sol:103); the owner can reopen it with setallowlistSale (line 189); recovery against the signer, no 1271 selector."
  claims: "bcfb31b412990c65f99bba71a1ef81883063b28ff4d7888497907b6aecb70590"
related: []
---

## What happens

Itsuki's getNFT checks the stored signer's ECDSA signature, and at the block getNFT is shut: neither the allowlist nor the public sale is active. The owner can turn one on; then a signer that takes real code breaks getNFT. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [getNFT](https://etherscan.io/address/0x25692da406889bf4db93f921063d9bc952bd01d0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [SetSignerAddress and setallowlistSale](https://etherscan.io/address/0x25692da406889bf4db93f921063d9bc952bd01d0#code) change the signer and reopen getNFT, which is shut at the block.
- The address recovered in its latest signature check on record is [0x95e8…dd5d](https://etherscan.io/address/0x95e85283ef094097b1b1638074594ba234c0dd5d), an account without code.

## Reviewer notes

### Mechanism

getNFT (contracts/Itsuki.sol, line 94) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. SetSignerAddress (contracts/Itsuki.sol, line 205) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistSaleActive() is false at the block, so getNFT reverts (line 103). The owner, an account without code that has sent transactions, can turn one on with setallowlistSale (line 189); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
