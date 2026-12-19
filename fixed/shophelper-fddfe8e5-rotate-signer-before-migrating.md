---
id: shophelper-fddfe8e5-rotate-signer-before-migrating
format: 2
title: 'shopHelper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its shop answers only another owner. If that owner hands the shop over, a signer with real code breaks buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  name: shopHelper
  code: verified
  code_url: https://etherscan.io/address/0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35#code
  copies: 1
  admin: '0x5c852791fe774bb41757711b37268f713e1d6559'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  file: contracts/utils/uniq/ShopHelper.sol
  line: 48
  has: return recoverSigner(ethSignedMessageHash, _signature) == owner();
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  fn: owner()(address)
  is: '0x5c852791fe774bb41757711b37268f713e1d6559'
  says: Its owner is 0x5c852791fe774bb41757711b37268f713e1d6559 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5c852791fe774bb41757711b37268f713e1d6559'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  file: './contracts/utils/uniq/ShopHelper.sol'
  line: 83
  has: 'IUniqCollections(_shopAddress).batchMintSelectedIds('
  says: 'buyToken, the signed entry, mints through the shop'
  for:
  - what
  - justification
  - notes
- id: shop
  call: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  fn: 'getShopAddress()(address)'
  is: '0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd'
  says: 'The shop is 0x8f2a…45dd'
  for:
  - what
  - evidence-2
  - notes
- id: guard-condition
  call: '0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd'
  data: '0x0fac0610000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'The shop refuses batchMintSelectedIds from this helper'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8f2a7af7aaf33ffe4e2c61ee91fde92cecea45dd'
  fn: 'owner()(address)'
  is: '0x43539ecfff4840982c8acd5dba3691f8b57d9307'
  says: 'At the block the shop''s owner is the OwnershipHolder 0x4353…9307'
  for:
  - what
  - evidence-2
  - notes
- id: holder-code
  code: '0x43539ecfff4840982c8acd5dba3691f8b57d9307'
  is: 'contract'
  says: 'The shop''s owner is a contract'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x43539ecfff4840982c8acd5dba3691f8b57d9307'
  file: 'contracts/v1/OwnershipHolder/OwnershipHolder.sol'
  lines:
  - 72
  - 76
  has: 'IUniqCollections(_contractAddress).transferOwnership(newOwner);'
  says: 'The holder''s owner can hand the shop over with pTransferOwnership'
  for:
  - what
  - evidence-2
  - notes
- id: holder-owner
  call: '0x43539ecfff4840982c8acd5dba3691f8b57d9307'
  fn: 'owner()(address)'
  is: '0xbe240e1cca75e845bba6cf5d5bc73fbda5038acc'
  says: 'The holder''s owner is 0xbe24…8acc'
  for:
  - what
  - evidence-2
  - notes
- id: holder-owner-code
  code: '0xbe240e1cca75e845bba6cf5d5bc73fbda5038acc'
  is: 'empty'
  says: 'That account has no code'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (ShopHelper.sol:48) checks ecrecover against owner(), with no ERC-1271 path; Ownable transferOwnership replaces the signer; owner 0x5c85\u20266559 has no code (nonce 360)."
  claims: "e9a439727b8aef517c99da09e84d22656d902b55a419fa4d615a06c2afa778ed"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: buyToken, the signed entry, mints through the shop; The shop refuses batchMintSelectedIds from this helper; At the block the shop's owner is the OwnershipHolder 0x4353\u20269307; The holder's owner can hand the shop over with pTransferOwnership. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "9a5fccf6ae842c26b5648f819c59b5a4b0c7f8f319611c84e5f08106648699cf"
related: []
---

## What happens

ShopHelper checks its owner's ECDSA signature for buys, but each buy mints through a shop that only the shop's owner may call, and that owner is another contract. Its owner can hand the shop over; then a signer that takes real code breaks buys. EIP-7702 delegations still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0xfddfe8e51477eda007bf3c3cc7d0197ea7a2ce35#code) changes the signer, and only the owner can call it; the shop it mints through answers only its owner, an [OwnershipHolder](https://etherscan.io/address/0x43539ecfff4840982c8acd5dba3691f8b57d9307#code) that can hand it over.
- The signer at the block is [0x5c85…6559](https://etherscan.io/address/0x5c852791fe774bb41757711b37268f713e1d6559), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/utils/uniq/ShopHelper.sol, line 36) recovers a signer on line 48 and tests it on line 48 against its owner (owner() returns 0x5c852791fe774bb41757711b37268f713e1d6559). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buyToken, the signed entry, mints through the shop's batchMintSelectedIds (line 83), which reverts for this helper with "Ownable: caller is not the owner"; the shop's owner is an OwnershipHolder contract, 0x4353…9307. That holder's owner, an account without code that has sent transactions, can hand the shop to the helper with pTransferOwnership (OwnershipHolder.sol, line 72); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #590 states the shut signed path and who can reopen it; migration notice and rating stand.
