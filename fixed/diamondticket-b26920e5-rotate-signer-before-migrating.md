---
id: diamondticket-b26920e5-rotate-signer-before-migrating
format: 2
title: 'DiamondTicket: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The whitelist window has ended and the mint cap is full. The owner can change both."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  name: DiamondTicket
  code: verified
  code_url: https://etherscan.io/address/0xb26920e53404e794cb29b39d286410fab3ad2ddd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc'
value:
  usd: 451
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 244
  has: return ECDSA.recover(hash, _signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 605
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  fn: signer()(address)
  is: '0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc'
  says: The signer it keeps in storage is 0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 147
  has: block.timestamp >= mintWhitelistEndTime
  says: 'Verified guard or reopening control: block.timestamp >= mintWhitelistEndTime'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 324
  has: _totalMinted() + _quantity > maxTicketAmount
  says: 'Verified guard or reopening control: _totalMinted() + _quantity > maxTicketAmount'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 406
  has: onlyOwner
  says: 'Verified guard or reopening control: onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 417
  has: mintWhitelistEndTime = _endTime
  says: 'Verified guard or reopening control: mintWhitelistEndTime = _endTime'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 509
  has: onlyOwner
  says: 'Verified guard or reopening control: onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 515
  has: _amount > 9547
  says: 'Verified guard or reopening control: _amount > 9547'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  source: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  file: contracts/DiamondTicket.sol
  line: 519
  has: maxTicketAmount = _amount
  says: 'Verified guard or reopening control: maxTicketAmount = _amount'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  fn: mintWhitelistEndTime()(uint256)
  is: 1667484001
  says: mintWhitelistEndTime at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  fn: maxTicketAmount()(uint256)
  is: 5022
  says: maxTicketAmount at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  fn: totalMinted()(uint256)
  is: 5022
  says: totalMinted at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-11
  call: '0xb26920e53404e794cb29b39d286410fab3ad2ddd'
  fn: owner()(address)
  is: '0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The whitelist window has ended and the mint cap is full. The owner can change both."
  claims: "6b5d7f599cf7720d41a504dd41454cb4df040e2c70041259cffe1c32958e9d56"
related: []
---

## What happens

DiamondTicket can still check a whitelist signature, but cannot mint a ticket with it. The window has ended and the lifetime cap is full. The owner can set a new window and raise the cap. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [whitelist mint](https://etherscan.io/address/0xb26920e53404e794cb29b39d286410fab3ad2ddd#code) enforces its time window and counts every ticket ever minted.
- [setSigner](https://etherscan.io/address/0xb26920e53404e794cb29b39d286410fab3ad2ddd#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe37a…57dc](https://etherscan.io/address/0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/DiamondTicket.sol, line 229) recovers a signer on line 244 and tests it on line 244 against the signer it keeps in storage (signer() returns 0xe37a64a3e769b55ea24bfe58a204b0ec8bd157dc). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DiamondTicket.sol, line 605) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- 5022 tickets were minted; burning a ticket does not change the lifetime count.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
