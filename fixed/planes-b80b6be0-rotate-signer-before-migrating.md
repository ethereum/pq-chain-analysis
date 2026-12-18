---
id: planes-b80b6be0-rotate-signer-before-migrating
format: 2
title: 'Planes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The collection is sold out. If the owner raises maxSupply, a real-code signer breaks coupon mints; replace it first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  name: Planes
  code: verified
  code_url: https://etherscan.io/address/0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27c272f649f561fa470dccedd426acda0eb57cce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  file: contracts/Planes.sol
  line: 143
  has: address signer = ECDSA.recover(digest, coupon.v, coupon.r, coupon.s);
  says: isVerified recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  file: contracts/Planes.sol
  line: 145
  has: require(signer != address(0), 'Invalid Sign');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  file: contracts/Planes.sol
  line: 196
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x10b37d3ede19d786bbaa63224c4775f6dc562676'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  file: contracts/Planes.sol
  line: 150
  has: "require(totalSupply() + numBurned + num <= maxSupply - reserved, \"Sold out\");"
  says: mintN, which both coupon mints call, needs room under maxSupply minus reserved
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply
  call: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  fn: totalSupply()(uint256)
  is: '555'
  says: 555 tokens exist
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max-supply
  call: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  fn: maxSupply()(uint256)
  is: '555'
  says: maxSupply is 555, so no token fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reserved
  call: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  fn: reserved()(uint256)
  is: '0'
  says: Nothing is reserved
  for:
  - notes
- id: supply-setter
  source: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  file: contracts/Planes.sol
  lines:
  - 188
  - 189
  has: "function setMaxSupply(uint256 max) external onlyOwner { maxSupply = max;"
  says: The owner can raise maxSupply
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb'
  fn: owner()(address)
  is: '0x27c272f649f561fa470dccedd426acda0eb57cce'
  says: The owner can raise maxSupply and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x27c272f649f561fa470dccedd426acda0eb57cce'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x27c272f649f561fa470dccedd426acda0eb57cce'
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
  note: "tools/verify_card.py, another model, from --prepare: isVerified recovers vs stored signer (Planes.sol:143-146); totalSupply=maxSupply=555, reserved 0; owner EOA can setMaxSupply/setAdminSigner"
  claims: "5b30d4df9c5a7f78bf28dbabaa9003b7df9830e78b43b4f0cf0e027177e1060c"
related: []
---

## What happens

Planes' coupon mints, its only signed functions, are closed: all 555 tokens exist. The owner can raise maxSupply; then claim and allowlist mints need the stored signer's ECDSA coupon, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintAllowlist/mintClaim](https://etherscan.io/address/0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb#code) check an ECDSA coupon, then mintN needs room under maxSupply.
- [setMaxSupply and setAdminSigner](https://etherscan.io/address/0xb80b6be0ccadbde3f4bf602040f38882fc0f8ebb#code) raise the cap and replace the signer; only the owner can call them.
- totalSupply and maxSupply are both 555; the owner is [0x27c2…7cce](https://etherscan.io/address/0x27c272f649f561fa470dccedd426acda0eb57cce), an account without code.

## Reviewer notes

### Mechanism

isVerified (contracts/Planes.sol, line 139) recovers a signer on line 143 and tests it on line 145 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/Planes.sol, line 196) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() and maxSupply() are 555, reserved() is 0, and mintN (Planes.sol, line 150) needs totalSupply + numBurned + num within maxSupply - reserved. The sale phase (slot 23, byte 20) is 2, Public. The owner, an account without code that has sent transactions, can raise the cap with setMaxSupply (lines 188-189); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sold-out supply and how it reopens; migration notice and rating stand.
