---
id: pifflepuppets-c306cdca-rotate-signer-before-migrating
format: 2
title: 'PifflePuppets: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The mint price expired in 2022. If an admin sets a new one, a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  name: PifflePuppets
  code: verified
  code_url: https://etherscan.io/address/0xc306cdca0073e1a99ae8d4d79c21c078ef449038#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  file: PifflePuppets.sol
  line: 156
  has: return keccak256(abi.encodePacked(minter, amount, slotId, validUntil)).toEthSignedMessageHash().recover(signat
  says: _canMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  file: PifflePuppets.sol
  line: 96
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  fn: signer()(address)
  is: '0xf46e92f654cfbb32b97ff47cc9ae4b928d902778'
  says: The signer it keeps in storage is 0xf46e92f654cfbb32b97ff47cc9ae4b928d902778 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf46e92f654cfbb32b97ff47cc9ae4b928d902778'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  file: 'PifflePuppets.sol'
  line: 126
  has: 'require(block.timestamp <= _priceValidUntil, "PifflePuppets: The price has expired");'
  says: 'mint reverts once the price has expired'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  slot: 14
  is: '0x0000000000000000000000000000000000000000000000000000000063838553'
  says: '_priceValidUntil (slot 14) is November 2022: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  file: 'PifflePuppets.sol'
  lines: [84, 86]
  has: 'function setPrice(uint256 mintPrice, uint256 priceValidUntil) public onlyRole(DEFAULT_ADMIN_ROLE) { _price = mintPrice; _priceValidUntil = priceValidUntil;'
  says: 'an admin can set a new price and date'
  for: [what, evidence-2, notes]
- id: shut-admin
  call: '0xc306cdca0073e1a99ae8d4d79c21c078ef449038'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x5501387a94f08a18cb274ff1ba91d5f769109478']
  is: true
  says: 'this account holds DEFAULT_ADMIN_ROLE'
  for: [what, evidence-2, notes]
- id: shut-admin-code
  code: '0x5501387a94f08a18cb274ff1ba91d5f769109478'
  is: empty
  says: 'the admin is an account without code'
  for: [notes]
- id: shut-admin-nonce
  nonce: '0x5501387a94f08a18cb274ff1ba91d5f769109478'
  min: 1
  says: 'the admin has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _canMint (PifflePuppets.sol:156) compares the ECDSA-recovered address with stored signer 0xf46e\u20262778 (no code), no 1271 path; admin-only changeSigner (line 96) can replace it, 4 admins hold the role"
  claims: "b065fe69c66d048df0ca9a2263450f3b14e73f8db8bed406bb3835194e4dc1ed"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _priceValidUntil (slot 14) is 1669563731 so mint reverts at line 126; setPrice (line 84) needs DEFAULT_ADMIN_ROLE, held by a codeless account"
  claims: "27885ffc19aed08c6557e5baeccafcb3f3c728446c8d1387a83e31ab1bd7d447"
related: []
---

## What happens

PifflePuppets's mint checks the stored signer's ECDSA signature and is shut at the block: its price expired in November 2022. If an admin sets a new price, a signer with real code breaks mints; EIP-7702 delegations still work.

## Evidence

- [_canMint](https://etherscan.io/address/0xc306cdca0073e1a99ae8d4d79c21c078ef449038#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and setPrice](https://etherscan.io/address/0xc306cdca0073e1a99ae8d4d79c21c078ef449038#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0xf46e…2778](https://etherscan.io/address/0xf46e92f654cfbb32b97ff47cc9ae4b928d902778), an account without code.

## Reviewer notes

### Mechanism

_canMint (PifflePuppets.sol, line 155) recovers a signer on line 156 and tests it on line 156 against the signer it keeps in storage (signer() returns 0xf46e92f654cfbb32b97ff47cc9ae4b928d902778). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (PifflePuppets.sol, line 96) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _priceValidUntil (slot 14) is 1669563731, so mint reverts at line 126. A DEFAULT_ADMIN_ROLE holder, 0x5501…9478, an account without code that has sent transactions, can set a new date with setPrice (line 84); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
