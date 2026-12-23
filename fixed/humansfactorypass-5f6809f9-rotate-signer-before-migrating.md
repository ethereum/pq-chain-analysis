---
id: humansfactorypass-5f6809f9-rotate-signer-before-migrating
format: 2
title: 'HumansFactoryPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every configured sale has ended. If one is opened, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  name: HumansFactoryPass
  code: verified
  code_url: https://etherscan.io/address/0x5f6809f90b6ca15663b1fd791d548631df3664a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8cd01a2a041bc682919a5cb7743fed6e521437c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  file: contracts/HumansFactoryPass.sol
  line: 166
  has: return signerAddress == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  file: contracts/HumansFactoryPass.sol
  line: 81
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xdc90586e77086e3a236ad5145df7b4bd7f628067'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  file: contracts/HumansFactoryPass.sol
  line: 140
  has: 'require(block.timestamp > _sale.startTime && block.timestamp < _sale.endTime, "HF: Sale is not active.");'
  says: saleMint runs only inside the sale's time window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-6-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '6'
  is: ['Human', true, 1648332000, 1648933200, 50000000000000000, 0, 333, 0]
  says: The latest configured sale (id 6) ended at 1648933200, in April 2022
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-0-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0'
  is: ['Team', true, 1648303200, 1648332000, 50000000000000000, 0, 333, 0]
  says: Sale 0 ended at 1648332000
  for:
  - notes
- id: sale-1-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '1'
  is: ['Team - Free', true, 1648303200, 1648335600, 0, 0, 333, 0]
  says: Sale 1 ended at 1648335600
  for:
  - notes
- id: sale-2-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '2'
  is: ['Elite', true, 1648303200, 1648332000, 50000000000000000, 0, 333, 0]
  says: Sale 2 ended at 1648332000
  for:
  - notes
- id: sale-3-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '3'
  is: ['Elite - Free', true, 1648303200, 1648332000, 0, 0, 333, 0]
  says: Sale 3 ended at 1648332000
  for:
  - notes
- id: sale-4-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '4'
  is: ['Hyper', true, 1648303200, 1648332000, 50000000000000000, 0, 333, 0]
  says: Sale 4 ended at 1648332000
  for:
  - notes
- id: sale-5-ended
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '5'
  is: ['Alpha', true, 1648303200, 1648332000, 50000000000000000, 0, 333, 0]
  says: Sale 5 ended at 1648332000
  for:
  - notes
- id: sale-7-empty
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: sales(uint256)(string,bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '7'
  is: ['', false, 0, 0, 0, 0, 0, 0]
  says: No sale 7 is configured
  for:
  - notes
- id: sale-setter
  source: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  file: contracts/HumansFactoryPass.sol
  lines:
  - 107
  - 109
  has: sales[_id] = saleParams(
  says: The owner can configure a sale with a new window
  for:
  - what
  - action
  - evidence-2
  - notes

- id: owner
  call: '0x5f6809f90b6ca15663b1fd791d548631df3664a8'
  fn: owner()(address)
  is: '0x8cd01a2a041bc682919a5cb7743fed6e521437c2'
  says: The owner can reopen the sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8cd01a2a041bc682919a5cb7743fed6e521437c2'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x8cd01a2a041bc682919a5cb7743fed6e521437c2'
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
  note: "tools/verify_card.py, another model, from --prepare: sales 0-6 all ended 2022, sale 7 empty; saleMint window check line 140; owner configureSale and setSignerAddress; ECDSA match line 166"
  claims: "20aa185c71091ac8024851d840eec6f7670591f5feab423b3adbaeb74aa1ee50"
related: []
---

## What happens

HumansFactoryPass's signed sales are dormant: saleMint runs only inside a sale's time window, and every configured sale ended in 2022. The owner can configure a new sale; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [saleMint](https://etherscan.io/address/0x5f6809f90b6ca15663b1fd791d548631df3664a8#code) runs only inside the sale window and checks an ECDSA signature against the stored signer when the sale asks for one.
- [configureSale and setSignerAddress](https://etherscan.io/address/0x5f6809f90b6ca15663b1fd791d548631df3664a8#code) open a new sale and replace the signer; only the owner can call them.
- Every configured sale ended in 2022; the owner is [0x8cd0…37c2](https://etherscan.io/address/0x8cd01a2a041bc682919a5cb7743fed6e521437c2), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/HumansFactoryPass.sol, line 165) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/HumansFactoryPass.sol, line 81) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signature path is dormant: saleMint needs block.timestamp inside a sale window; sales 0 to 6 ended by 1648933200 (2022) and sale 7 is empty. The owner (no code, 31 transactions) can open one with configureSale.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended sale windows and how it reopens; migration notice and rating stand.
