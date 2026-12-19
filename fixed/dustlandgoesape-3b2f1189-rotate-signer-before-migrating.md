---
id: dustlandgoesape-3b2f1189-rotate-signer-before-migrating
format: 2
title: 'DustlandGoesApe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The sale ended in 2022. A new sale reopens signed mints; a real-code signer then breaks them; replace it first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  name: DustlandGoesApe
  code: verified
  code_url: https://etherscan.io/address/0x3b2f1189b9372c4b6c569a497ad241112d8824c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  file: contracts/ERC721/DustlandGoesApe.sol
  line: 73
  has: checkSignature(_msgSender(), _signatureId, address(this), block.chainid, _signature) == _signerAddress,
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  file: contracts/ERC721/DustlandGoesApe.sol
  line: 154
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x442816a2a964e516dd37f201cd13339082cd4480'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  file: contracts/ERC721/DustlandGoesApe.sol
  line: 82
  has: "require(block.timestamp <= endTime && block.timestamp >= startTime, \"not in sale\");"
  says: _mintToken, which the signed mint calls, needs the time within the sale window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: end-time
  call: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  fn: endTime()(uint256)
  is: '1653750000'
  says: The sale ended at 1653750000 (2022-05-28), before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-live
  call: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  fn: saleLive()(bool)
  is: 'false'
  says: The sale is not live at the block
  for:
  - what
  - evidence-3
  - notes
- id: window-setter
  source: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  file: contracts/ERC721/DustlandGoesApe.sol
  lines:
  - 39
  - 43
  has: "function startSale(uint256 startTime_, uint256 duration) external onlyOwner{"
  says: The owner can start a new sale window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x3b2f1189b9372c4b6c569a497ad241112d8824c1'
  fn: owner()(address)
  is: '0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e'
  says: The owner can start a sale and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: signed mint needs the sale window (line 82), ended 2022-05-28; owner EOA can startSale a new window and setSignerAddress (lines 39,154)"
  claims: "d24f51dbc95546eb52579d5c22f5bdd0d4d985c6385f677c8da397b669f98153"
related: []
---

## What happens

DustlandGoesApe's signed mint is closed: its sale window ended in May 2022. The owner can start a new sale; then signed mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x3b2f1189b9372c4b6c569a497ad241112d8824c1#code) checks an ECDSA signature against the stored signer and mints only within the sale window.
- [startSale and setSignerAddress](https://etherscan.io/address/0x3b2f1189b9372c4b6c569a497ad241112d8824c1#code) open a new window and replace the signer; only the owner can call them.
- The sale ended at 1653750000 (2022-05-28); the owner is [0x23eb…854e](https://etherscan.io/address/0x23eb249ca2ad5e2b5ec9ad0439ffe9f4d8cc854e), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/ERC721/DustlandGoesApe.sol, line 69) recovers a signer on line 73 and tests it on line 73 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/ERC721/DustlandGoesApe.sol, line 154) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: endTime() is 1653750000 (2022-05-28), saleLive() and started() are false, and _mintToken (DustlandGoesApe.sol, line 82) needs the time in the window. The other mint is for whitelisted addresses, not this path. The owner, an account without code that has sent transactions, can open a new window with startSale (lines 39-43); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended sale window and how it reopens; migration notice and rating stand.
