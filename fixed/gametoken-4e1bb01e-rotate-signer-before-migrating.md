---
id: gametoken-4e1bb01e-rotate-signer-before-migrating
format: 2
title: 'GameToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist and sale are closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  name: GameToken
  code: verified
  code_url: https://etherscan.io/address/0x4e1bb01ee7a835629d15cfc43d0c7feeede18353#code
  copies: 3
  family: de0759900382af3d2f47fe0ecf4cc32a
  upgradeable: 'no'
  admin: '0x96c80ab80a920efd32485bc2fb9dfec601f357e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 138
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  file: contracts/GameToken.sol
  line: 45
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  file: contracts/GameToken.sol
  line: 107
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbda703092c8daee2e2bd651b9482d5a75d332ec1'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  file: 'GameToken.sol'
  line: 53
  has: 'require(whitelistOpen, "Whitelist minting is not open");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  fn: 'whitelistOpen()(bool)'
  is: false
  says: 'whitelistOpen at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  file: 'GameToken.sol'
  lines: [103, 104]
  has: 'function toggleWhitelist() external onlyOwner { whitelistOpen = !whitelistOpen;'
  says: 'the owner can open one with toggleWhitelist'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  fn: 'owner()(address)'
  is: '0x96c80ab80a920efd32485bc2fb9dfec601f357e6'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  fn: 'saleOpen()(bool)'
  is: false
  says: 'the sale is closed'
  for: [what, notes]
- id: shut-also-1
  source: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  file: 'GameToken.sol'
  line: 68
  has: 'require(saleOpen, "Minting is not open");'
  says: 'mint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0x4e1bb01ee7a835629d15cfc43d0c7feeede18353'
  file: 'GameToken.sol'
  lines: [99, 100]
  has: 'function toggleSale() external onlyOwner { saleOpen = !saleOpen;'
  says: 'the owner can reopen mint'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (whitelistOpen() read; GameToken.sol:53); the owner can reopen it with toggleWhitelist (line 103); recovery against the signer, no 1271 selector."
  claims: "8d5dc831ea8f5fc559a994c69c96617a41a6c7f10fa16e023a50b9c207b01e56"
related: []
---

## What happens

GameToken's whitelistMint checks the stored signer's ECDSA signature, and at the block whitelistMint is shut: the whitelist and sale are closed. The owner can open one; then a signer that takes real code breaks whitelistMint. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x4e1bb01ee7a835629d15cfc43d0c7feeede18353#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleWhitelist](https://etherscan.io/address/0x4e1bb01ee7a835629d15cfc43d0c7feeede18353#code) change the signer and reopen whitelistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xbda7…2ec1](https://etherscan.io/address/0xbda703092c8daee2e2bd651b9482d5a75d332ec1), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/GameToken.sol, line 44) recovers a signer on line 45 and tests it on line 45 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/GameToken.sol, line 107) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistOpen() and saleOpen() are false, so whitelistMint (line 53) and mint revert. The owner, an account without code that has sent transactions, can open them with toggleWhitelist (line 103) or the sale toggle; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
