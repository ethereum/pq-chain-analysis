---
id: portalnft-d374410e-rotate-signer-before-migrating
format: 2
title: 'PortalNft: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  name: PortalNft
  code: verified
  code_url: https://etherscan.io/address/0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae3eace7d708881d1f439ee41d733297f38a328e'
value:
  usd: 1121
  basis: held
activity:
  txs_90d: 113
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  file: contracts/PortalNft.sol
  line: 115
  has: address signer = _verify(voucher);
  says: voucherMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  file: contracts/PortalNft.sol
  line: 116
  has: require(hasRole(BOUNCER_ROLE, signer), "signature invalid");
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5ff5b84613452cad1d8b2e309a9d65b6271567b6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  file: 'PortalNft.sol'
  line: 113
  has: 'whenNotPaused'
  says: 'voucherMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: voucherMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  file: 'ERC1155Bouncer.sol'
  lines: [52, 53]
  has: 'function unpause() external onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc'
  fn: 'owner()(address)'
  is: '0xae3eace7d708881d1f439ee41d733297f38a328e'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: voucherMint is shut at the block (paused() read; PortalNft.sol:113); the owner can reopen it with unpause (line 52); recovery against the signer, no 1271 selector."
  claims: "992d4cefaa6fbb0d4c441ce013508b74ec68d0a0b4baa4958ba18ae328a4c786"
related: []
---

## What happens

PortalNft's voucherMint checks the stored signer's ECDSA signature, and at the block voucherMint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks voucherMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [voucherMint](https://etherscan.io/address/0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- At the block the contract is paused; the owner can unpause it with [unpause](https://etherscan.io/address/0xd374410e9bb22f3771ffbd0b40a07c0cf44a04fc#code).
- The address recovered in its latest signature check on record is [0x5ff5…67b6](https://etherscan.io/address/0x5ff5b84613452cad1d8b2e309a9d65b6271567b6), an account without code.

## Reviewer notes

### Mechanism

voucherMint (contracts/PortalNft.sol, line 113) recovers a signer on line 115 and tests it on line 116 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so voucherMint reverts (line 113). The owner, an account without code that has sent transactions, can unpause it with unpause (line 52); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
