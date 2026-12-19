---
id: theordiapecamp-993c090c-rotate-signer-before-migrating
format: 2
title: 'TheOrdiApeCamp: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The price has expired. If an admin renews it, a signer with real code breaks mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x993c090c029b506ae2311175b1936b04337970c0'
  name: TheOrdiApeCamp
  code: verified
  code_url: https://etherscan.io/address/0x993c090c029b506ae2311175b1936b04337970c0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 79
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x993c090c029b506ae2311175b1936b04337970c0'
  file: TheOrdiApeCamp.sol
  line: 145
  has: return keccak256(abi.encodePacked(minter, amount, slotId, validUntil)).toEthSignedMessageHash().recover(signat
  says: _canMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x993c090c029b506ae2311175b1936b04337970c0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x993c090c029b506ae2311175b1936b04337970c0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x993c090c029b506ae2311175b1936b04337970c0'
  file: TheOrdiApeCamp.sol
  line: 92
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x993c090c029b506ae2311175b1936b04337970c0'
  fn: signer()(address)
  is: '0x0dfa87c18e85c388f68568341865d9e08e55fcf3'
  says: The signer it keeps in storage is 0x0dfa87c18e85c388f68568341865d9e08e55fcf3 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x0dfa87c18e85c388f68568341865d9e08e55fcf3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: price-condition
  source: '0x993c090c029b506ae2311175b1936b04337970c0'
  file: 'TheOrdiApeCamp.sol'
  line: 122
  has: 'require(block.timestamp <= _priceValidUntil, "TheOrdiApeCamp: The price has expired");'
  says: 'A mint needs the stored price to be valid at the block time'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: price-expired
  storage: '0x993c090c029b506ae2311175b1936b04337970c0'
  slot: 13
  is: '0x00000000000000000000000000000000000000000000000000000000646f3ddf'
  says: '_priceValidUntil is 1,685,011,935, before the block time'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: price-setter
  source: '0x993c090c029b506ae2311175b1936b04337970c0'
  file: 'TheOrdiApeCamp.sol'
  lines:
  - 80
  - 82
  has: 'function setPrice(uint256 mintPrice, uint256 priceValidUntil) public onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: 'An admin can renew the price'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin-count
  call: '0x993c090c029b506ae2311175b1936b04337970c0'
  fn: 'getRoleMemberCount(bytes32)(uint256)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: 'One account holds the admin role'
  for:
  - evidence-3
  - notes
- id: admin
  call: '0x993c090c029b506ae2311175b1936b04337970c0'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xce2d98c0693dbf1e9f6365399d1ff669d0348e08'
  says: 'The admin can renew the price and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-code
  code: '0xce2d98c0693dbf1e9f6365399d1ff669d0348e08'
  is: 'empty'
  says: 'The admin has no code'
  for:
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0xce2d98c0693dbf1e9f6365399d1ff669d0348e08'
  min: 1
  says: 'The admin''s transaction count at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: mint recovers against stored signer (TheOrdiApeCamp.sol:145); price expired (slot 13); admin 0xce2d\u2026 EOA can setPrice and changeSigner (:80,:92); no 1271"
  claims: "66b21b9e1fac31a72dde7857497038233ef886d800d9cabe89687a8619f5b3b6"
related: []
---

## What happens

TheOrdiApeCamp's mint, its only signed function, is dormant: the stored price has expired. An admin can set a new one; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. An admin can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x993c090c029b506ae2311175b1936b04337970c0#code) needs an unexpired stored price and an ECDSA signature from the stored signer.
- [setPrice and changeSigner](https://etherscan.io/address/0x993c090c029b506ae2311175b1936b04337970c0#code) renew the price and replace the signer; only an admin can call them.
- The price expired before the block; the only admin is [0xce2d…8e08](https://etherscan.io/address/0xce2d98c0693dbf1e9f6365399d1ff669d0348e08), an account without code.

## Reviewer notes

### Mechanism

_canMint (TheOrdiApeCamp.sol, line 144) recovers a signer on line 145 and tests it on line 145 against the signer it keeps in storage (signer() returns 0x0dfa87c18e85c388f68568341865d9e08e55fcf3). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (TheOrdiApeCamp.sol, line 92) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _priceValidUntil (slot 13) is 1,685,011,935, before the block's time, and mint (line 122) needs block.timestamp <= it; the caller's own deadline cannot change it. The only DEFAULT_ADMIN_ROLE member, an account without code that has sent transactions, can renew it with setPrice (line 80); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the expired stored price and the admin's setPrice that renews it; migration notice and rating stand.
