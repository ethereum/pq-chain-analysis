---
id: whattyclub-064d54c8-rotate-signer-before-migrating
format: 2
title: 'WhattyClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mints are shut (windows over, paused). The owner can reopen them; then a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  name: WhattyClub
  code: verified
  code_url: https://etherscan.io/address/0x064d54c858f884698ef34b1cae5d989a2414e1b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce08768f272f313da1327341bcf774c89a38efd9'
value:
  usd: 97
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  line: 90
  has: require(whitelistSalesSignature(wallet,_count,_max,_signature) == owner(), "Not allowed to mint");
  says: whitelistSalesMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  fn: owner()(address)
  is: '0xce08768f272f313da1327341bcf774c89a38efd9'
  says: Its owner is 0xce08768f272f313da1327341bcf774c89a38efd9 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xce08768f272f313da1327341bcf774c89a38efd9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: whitelist-condition
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  lines:
  - 54
  - 56
  has: if (_msgSender() != owner()) { require(whitelistSalesIsOpen(), "Whitelist Sales not open"); require(!emergencyPause, "It's an emergency!..");
  says: whitelistSalesMint reverts for any caller but the owner unless the whitelist window is open and the emergency pause is off
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-condition
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  lines:
  - 62
  - 64
  has: if (_msgSender() != owner()) { require(preSalesIsOpen(), "PreSales not open"); require(!emergencyPause, "It's an emergency!..");
  says: preSalesMint, the other signed mint, reverts for any caller but the owner unless the presale window is open and the emergency pause is off
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: whitelist-window
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  line: 209
  has: return block.timestamp >= whitelistSalesStart && block.timestamp < preSalesStart;
  says: the whitelist window ends when the presale starts
  for:
  - what
  - notes
- id: presale-window
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  line: 212
  has: return block.timestamp >= preSalesStart && block.timestamp < publicSalesStart;
  says: the presale window ends when the public sale starts
  for:
  - what
  - notes
- id: whitelist-now
  call: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  fn: whitelistSalesIsOpen()(bool)
  is: false
  says: the whitelist window is closed at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-now
  call: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  fn: preSalesIsOpen()(bool)
  is: false
  says: the presale window is closed at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pause-now
  call: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  fn: emergencyPause()(bool)
  is: true
  says: the emergency pause is on at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-setter
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  lines:
  - 225
  - 226
  has: function setPreSalesStart(uint256 _start) public onlyOwner { preSalesStart = _start;
  says: the owner can move the presale start, which reopens the whitelist window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: public-setter
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  lines:
  - 229
  - 230
  has: function setPublicSalesStart(uint256 _start) public onlyOwner { publicSalesStart = _start;
  says: the owner can move the public sale start, which reopens the presale window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: pause-setter
  source: '0x064d54c858f884698ef34b1cae5d989a2414e1b6'
  file: usr/src/app/contracts/WhattyClub.sol
  lines:
  - 233
  - 234
  has: function dontPressThisButton(bool _pause) public onlyOwner { emergencyPause = _pause;
  says: the owner can turn the emergency pause off
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-live
  nonce: '0xce08768f272f313da1327341bcf774c89a38efd9'
  min: 1
  says: the owner's account has sent transactions, so it can reopen the sale windows
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mints accept only ECDSA.recover == owner() (WhattyClub.sol:90,118), no 1271; windows closed and paused at block but owner-only setters (225-234) reopen; owner is a live EOA"
  claims: "eece05c4c71f019c4d55fa062eb70608e52324d70df1f4b6f7929ba96f78a5d4"
related: []
---

## What happens

WhattyClub checks its owner's ECDSA signature for whitelist and presale mints, but both are shut at the block: their sale windows are over and the emergency pause is on. The owner can move the windows and lift the pause; then an owner with real code breaks them. EIP-7702 delegations still work.

## Evidence

- [whitelistSalesMint and preSalesMint](https://etherscan.io/address/0x064d54c858f884698ef34b1cae5d989a2414e1b6#code) need an open sale window and no pause, then recover the signature with ECDSA and accept only the owner.
- [setPreSalesStart, setPublicSalesStart, dontPressThisButton](https://etherscan.io/address/0x064d54c858f884698ef34b1cae5d989a2414e1b6#code) move the windows and the pause; only the owner can call them. transferOwnership changes the signer.
- Both windows are closed and the pause is on at the block; the owner is [0xce08…efd9](https://etherscan.io/address/0xce08768f272f313da1327341bcf774c89a38efd9), an account without code.

## Reviewer notes

### Mechanism

whitelistSalesMint (usr/src/app/contracts/WhattyClub.sol, line 80) recovers a signer on line 90 and tests it on line 90 against its owner (owner() returns 0xce08768f272f313da1327341bcf774c89a38efd9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: for any caller but the owner, whitelistSalesMint (lines 54-56) and preSalesMint (lines 62-64) require an open window and emergencyPause off; whitelistSalesIsOpen() and preSalesIsOpen() are false and emergencyPause() is true at the block; 4,128 of 10,000 are minted. The owner, an account without code that has sent transactions, can reopen the windows with setPreSalesStart (line 225) or setPublicSalesStart (line 229) and lift the pause with dontPressThisButton (line 233); the path is not closed for good. The owner itself skips these checks, but it is also the signer.
- Ruled out: It last recovered a signature on record on 2021-12-15, recovering 0xce08…efd9; 11 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the closed sale windows and the emergency pause and the owner's way to reopen them; migration notice and rating stand.
