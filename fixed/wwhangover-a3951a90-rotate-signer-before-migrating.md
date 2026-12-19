---
id: wwhangover-a3951a90-rotate-signer-before-migrating
format: 2
title: 'WWHangover: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist sale is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  name: WWHangover
  code: verified
  code_url: https://etherscan.io/address/0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd82957e587921ae817fb4eabc4fc65339f6412f2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  file: WWHangover.sol
  line: 1521
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  file: WWHangover.sol
  line: 1522
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  file: WWHangover.sol
  line: 1510
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x59dc6a20aeccd93eea4f98869d54df6661970989'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wl-guard
  source: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  file: 'WWHangover.sol'
  line: 1460
  has: 'require( WLSaleIsActive, "Whitelist sale paused" );'
  says: 'mintHangoverWL needs WLSaleIsActive, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wl-off
  call: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  fn: 'WLSaleIsActive()(bool)'
  is: 'false'
  says: 'WLSaleIsActive is false at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: wl-setter
  source: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  file: 'WWHangover.sol'
  lines:
  - 1485
  - 1486
  has: 'function updateWLSaleStatus(bool status) public onlyOwner { WLSaleIsActive = status;'
  says: 'The owner can turn the whitelist sale on'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4'
  fn: 'owner()(address)'
  is: '0xd82957e587921ae817fb4eabc4fc65339f6412f2'
  says: 'The owner can reopen the sale and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xd82957e587921ae817fb4eabc4fc65339f6412f2'
  is: 'contract'
  says: 'The owner is a contract'
  for:
  - evidence-3
  - notes
- id: owner-threshold
  call: '0xd82957e587921ae817fb4eabc4fc65339f6412f2'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'The owner is a Safe that needs 2 signatures'
  for:
  - evidence-3
  - notes
- id: owner-safe-nonce
  call: '0xd82957e587921ae817fb4eabc4fc65339f6412f2'
  fn: 'nonce()(uint256)'
  is: 44
  says: 'The Safe has executed 44 transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: WLSaleIsActive false; owner Safe (threshold 2) can updateWLSaleStatus and setSignerAddress; ECDSA vs stored signer, no 1271"
  claims: "1cfa5632a8faa7bde1daa3190c62140e43b831c5dc4ca8c5999c495640ecada7"
related: []
---

## What happens

WWHangover's whitelist mint is dormant: WLSaleIsActive is false. The owner, a Safe, can turn it on; then whitelist mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [mintHangoverWL](https://etherscan.io/address/0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4#code) needs WLSaleIsActive, then checks an ECDSA signature against the stored signer.
- [updateWLSaleStatus](https://etherscan.io/address/0xa3951a90d60eaaffa28e5b32610e12bfe85bbfb4#code) turns the whitelist sale on; only the owner can call it, and setSignerAddress replaces the signer.
- The whitelist sale is off; the owner is [0xd829…12f2](https://etherscan.io/address/0xd82957e587921ae817fb4eabc4fc65339f6412f2), a Safe that needs 2 signatures.

## Reviewer notes

### Mechanism

_validateSignature (WWHangover.sol, line 1514) recovers a signer on line 1521 and tests it on line 1522 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (WWHangover.sol, line 1510) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: WLSaleIsActive is false and mintHangoverWL (line 1460) needs it. The owner, a Safe with threshold 2 that has executed transactions, can turn it on with updateWLSaleStatus (line 1485); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states WLSaleIsActive off and the owner Safe's updateWLSaleStatus that reopens it; migration notice and rating stand.
