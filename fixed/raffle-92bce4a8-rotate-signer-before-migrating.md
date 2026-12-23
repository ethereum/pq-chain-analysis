---
id: raffle-92bce4a8-rotate-signer-before-migrating
format: 2
title: 'Raffle: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  name: Raffle
  code: verified
  code_url: https://etherscan.io/address/0x92bce4a82f1407c711b889e34fe8cb9b49f02217#code
  copies: 1
  upgradeable: 'no'
  admin: '0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace the signer with setSignAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  file: contracts/ERC721/Raffle.sol
  line: 117
  has: checkSignature(_msgSender(), _signatureId, address(this), block.chainid, _signature) == signAddress,
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  file: contracts/ERC721/Raffle.sol
  line: 209
  has: function setSignAddress
  says: setSignAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  fn: signAddress()(address)
  is: '0x7dc051fae4dbfa346a206576db70e1f66a3c3c4b'
  says: The signer it keeps in storage is 0x7dc051fae4dbfa346a206576db70e1f66a3c3c4b at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7dc051fae4dbfa346a206576db70e1f66a3c3c4b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  file: 'Raffle.sol'
  line: 114
  has: 'require(paused == 0, "Not in sale");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  file: 'Raffle.sol'
  lines: [188, 189]
  has: 'function toggleSale() external onlyOwner { paused = paused == 0 ? 1 : 0;'
  says: 'the owner can turn it off with toggleSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x92bce4a82f1407c711b889e34fe8cb9b49f02217'
  fn: 'owner()(address)'
  is: '0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (paused() read; Raffle.sol:114); the owner can reopen it with toggleSale (line 188); recovery against the signer, no 1271 selector."
  claims: "56dff567581c8803b4d90f8271601fe1d589ee7286c508ccd47d42bdb79bbb8d"
related: []
---

## What happens

Raffle's mint checks the stored signer's ECDSA signature, and at the block mint is shut: paused is on. The owner can turn it off; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x92bce4a82f1407c711b889e34fe8cb9b49f02217#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignAddress and toggleSale](https://etherscan.io/address/0x92bce4a82f1407c711b889e34fe8cb9b49f02217#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0x7dc0…3c4b](https://etherscan.io/address/0x7dc051fae4dbfa346a206576db70e1f66a3c3c4b), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/ERC721/Raffle.sol, line 107) recovers a signer on line 117 and tests it on line 117 against the signer it keeps in storage (signAddress() returns 0x7dc051fae4dbfa346a206576db70e1f66a3c3c4b). Neither isValidSignature selector is in the code, so that account is never asked. setSignAddress (contracts/ERC721/Raffle.sol, line 209) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so mint reverts (line 114). The owner, an account without code that has sent transactions, can turn it off with toggleSale (line 188); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
