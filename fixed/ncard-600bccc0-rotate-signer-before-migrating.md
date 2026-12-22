---
id: ncard-600bccc0-rotate-signer-before-migrating
format: 2
title: 'nCard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The mint price has expired. If the admin sets a new one, a signer with real code breaks mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  name: nCard
  code: verified
  code_url: https://etherscan.io/address/0x600bccc04f4597c6e34827840f75a281f1e74240#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  file: nCard.sol
  line: 129
  has: return keccak256(abi.encodePacked(minter, amount, slotId, validUntil)).toEthSignedMessageHash().recover(signat
  says: _canMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  file: nCard.sol
  line: 123
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0b264142dcd831f742f0f75f5cf52241aee8150b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: price-condition
  source: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  file: 'nCard.sol'
  line: 95
  has: 'require(block.timestamp <= _priceValidUntil, "nCard: The price has expired");'
  says: 'mint, the only caller of the signature check, needs an unexpired price'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: price-expired
  call: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  fn: 'price()(uint256,uint256)'
  is:
  - '200000000000000000'
  - '1651388399'
  says: 'The price expired at 1651388399 (May 2022), long before the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: price-setter
  source: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  file: 'nCard.sol'
  lines:
  - 67
  - 69
  has: 'function setPrice(uint256 mintPrice, uint256 priceValidUntil) public onlyRole(DEFAULT_ADMIN_ROLE) { _price = mintPrice; _priceValidUntil = priceValidUntil;'
  says: 'The admin can set a new price and expiry'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin-count
  call: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  fn: 'getRoleMemberCount(bytes32)(uint256)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: 'One account holds the admin role'
  for:
  - notes
- id: admin
  call: '0x600bccc04f4597c6e34827840f75a281f1e74240'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xc6155fd3cc7554e423e80f6634438f769d74ce24'
  says: 'The admin can reopen the mint and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: admin-code
  code: '0xc6155fd3cc7554e423e80f6634438f769d74ce24'
  is: 'empty'
  says: 'The admin is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0xc6155fd3cc7554e423e80f6634438f769d74ce24'
  min: 1
  says: 'The admin has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: _canMint (nCard.sol:129) checks stored signer, no 1271; price valid until 1651388399, long past; the single EOA admin can setPrice and changeSigner"
  claims: "f9d7ba08dbc8c5c10e9868192cdf572383dab805f84f2e0aa9ad60ee992a6317"
related: []
---

## What happens

nCard's mint, its only signed function, is shut: its price expired in May 2022. The admin can set a new price; then mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The admin can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x600bccc04f4597c6e34827840f75a281f1e74240#code) needs an unexpired price and checks an ECDSA signature against the stored signer.
- [changeSigner and setPrice](https://etherscan.io/address/0x600bccc04f4597c6e34827840f75a281f1e74240#code) replace the signer and set a new price and expiry; only the admin role can call them.
- The price expired in May 2022; the only admin is [0xc615…ce24](https://etherscan.io/address/0xc6155fd3cc7554e423e80f6634438f769d74ce24), an account without code.

## Reviewer notes

### Mechanism

_canMint (nCard.sol, line 128) recovers a signer on line 129 and tests it on line 129 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (nCard.sol, line 123) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: price() returns an expiry of 1651388399 and mint needs block.timestamp at or before it (line 95); a slot's own validUntil cannot extend it. The only admin (getRoleMemberCount is 1), an account without code that has sent transactions, can set a new expiry with setPrice (line 67); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the expired mint price and the admin's setPrice that reopens it; migration notice and rating stand.
