---
id: soulware-6d9e65c3-rotate-signer-before-migrating
format: 2
title: 'Soulware: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  name: Soulware
  code: verified
  code_url: https://etherscan.io/address/0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353#code
  copies: 2
  family: 5fd794bda42f5f475ed70fb068fd1cd7
  upgradeable: 'no'
  admin: '0x7c776c5f858add3266dfc2f9bc377baa284d6c6b'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSignAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  file: usr/src/app/contracts/Soulware.sol
  line: 171
  has: 'require(checkSignature(wallet, _isCert, _count, _signatureId, _signature) == signAddress, "Signature error
    : b'
  says: preSalesMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  file: usr/src/app/contracts/Soulware.sol
  line: 231
  has: function setSignAddress
  says: setSignAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  fn: signAddress()(address)
  is: '0x8dbc595035d597f923fd417ed84d288b6d0e2a32'
  says: The signer it keeps in storage is 0x8dbc595035d597f923fd417ed84d288b6d0e2a32 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x8dbc595035d597f923fd417ed84d288b6d0e2a32'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  file: 'usr/src/app/contracts/Soulware.sol'
  line: 156
  has: 'return sales[_name].start > 0 && block.timestamp >= sales[_name].start && block.timestamp <= sales[_name].end  && !sales[_name].paused;'
  says: 'preSalesMint (isOpen, line 128) reverts unless the PRESALES window is open and not paused'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  fn: 'saleIsOpen(string)(bool)'
  args: ['PRESALES']
  is: false
  says: 'the presale is not open at the block: preSalesMint is shut'
  for: [what, evidence-2, justification, notes]
- id: shut-window
  call: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  fn: 'sales(string)(uint64,uint64,int16,uint8,uint256,bool)'
  args: ['PRESALES']
  is: [1639166400, 1639252799, 6, 6, 75000000000000000, false]
  says: 'the PRESALES window ends at 1639252799 and is not paused: it is shut by its end time'
  for: [what, evidence-2, justification, notes]
- id: shut-setter
  source: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  file: 'usr/src/app/contracts/Soulware.sol'
  lines: [148, 149]
  has: 'function setSale(string memory _name, Sale memory _sale) public onlyOwner{ sales[_name] = _sale;'
  says: 'the owner can set a new presale window with setSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  fn: 'owner()(address)'
  is: '0x7c776c5f858add3266dfc2f9bc377baa284d6c6b'
  says: 'the owner, who can call setSale, is 0x7c776c5f858add3266dfc2f9bc377baa284d6c6b'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x7c776c5f858add3266dfc2f9bc377baa284d6c6b'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-owner-live
  nonce: '0x7c776c5f858add3266dfc2f9bc377baa284d6c6b'
  min: 1
  says: 'the owner has sent transactions: a live key'
  for: [what, evidence-2, notes]
- id: shut-supply
  call: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  fn: 'maxSupply(uint256)(uint256)'
  args: [0]
  is: 4952
  says: 'the sale cap at the block is 4952'
  for: [notes]
- id: shut-minted
  call: '0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353'
  fn: 'publicMinted()(uint16)'
  is: 2397
  says: '2397 counted against the cap: it is not sold out, so the cap does not close the path for good'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSalesMint requires signAddress (line 171, no 1271); PRESALES window ended 1639252799; live code-less owner (nonce 39) can setSale and setSignAddress; 2397 of 4952 minted"
  claims: "3c72f842b8062da4bf4d8af7544bf51c834b2c95415478256fa8349bb4bc1208"
related: []
---

## What happens

Soulware's preSalesMint checks the stored signer's ECDSA signature, and at the block preSalesMint is shut: its sale window has ended. The owner can set a new window; then a signer that takes real code breaks preSalesMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [preSalesMint](https://etherscan.io/address/0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignAddress](https://etherscan.io/address/0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353#code) changes the signer; only the owner can call it. The presale window has ended; the owner can set a new one with [setSale](https://etherscan.io/address/0x6d9e65c3e51837171eebbb4c11808bb9c2ea9353#code).
- The signer at the block is [0x8dbc…2a32](https://etherscan.io/address/0x8dbc595035d597f923fd417ed84d288b6d0e2a32), an account without code.

## Reviewer notes

### Mechanism

preSalesMint (usr/src/app/contracts/Soulware.sol, line 163) recovers a signer on line 171 and tests it on line 171 against the signer it keeps in storage (signAddress() returns 0x8dbc595035d597f923fd417ed84d288b6d0e2a32). Neither isValidSignature selector is in the code, so that account is never asked. setSignAddress (usr/src/app/contracts/Soulware.sol, line 231) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsOpen("PRESALES") is false at the block, as the window ended at 1639252799 (line 156), so preSalesMint reverts in isOpen (line 128). The owner, an account without code that has sent transactions, can set a new window with setSale (line 148); 2397 of the 4952 cap are counted, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
