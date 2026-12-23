---
id: momoconft-10f30f4c-rotate-signer-before-migrating
format: 2
title: 'MomocoNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist sale is over. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  name: MomocoNFT
  code: verified
  code_url: https://etherscan.io/address/0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0c6fbeec7ce01a1614c81e04ddd7e909a88419d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  file: contracts/MomocoNFT.sol
  line: 211
  has: address[] memory signList = recoverAddresses(hash, _signatures);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  file: contracts/MomocoNFT.sol
  line: 204
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe0c6fbeec7ce01a1614c81e04ddd7e909a88419d'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  file: 'contracts/MomocoNFT.sol'
  line: 94
  has: 'require(_public_sell_start == 0, "Private sale is over");'
  says: 'purchaseWhitelist, the caller of verify, runs only while the public sale start is zero'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sell-type
  source: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  file: 'contracts/MomocoNFT.sol'
  lines:
  - 81
  - 82
  has: 'if (_public_sell_start > 0) { return 2;'
  says: 'querySellType returns 2 when the public sale start is set'
  for:
  - what
  - evidence-3
  - notes
- id: sale-closed
  call: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  fn: 'querySellType()(uint256)'
  is: '2'
  says: 'The public sale start is set at the block, so the whitelist sale is over'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: public-start
  storage: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  slot: '0xd'
  is: '0x00000000000000000000000000000000000000000000000000000000625c2b70'
  says: 'The public sale start time is set'
  for:
  - notes
- id: mint-limit
  storage: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'The per-wallet mint limit is zero'
  for:
  - notes
- id: sale-setter
  source: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  file: 'contracts/MomocoNFT.sol'
  lines:
  - 200
  - 201
  has: 'function updatePublicSale(uint256 time_) external onlyOwner { _public_sell_start = time_;'
  says: 'The owner can clear the public sale start and reopen the whitelist sale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: limit-setter
  source: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  file: 'contracts/MomocoNFT.sol'
  lines:
  - 192
  - 193
  has: 'function updateMintLimit(uint256 limit_) external onlyOwner { MINT_LIMIT = limit_;'
  says: 'The owner can raise the mint limit'
  for:
  - notes
- id: owner
  call: '0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4'
  fn: 'owner()(address)'
  is: '0xe0c6fbeec7ce01a1614c81e04ddd7e909a88419d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xe0c6fbeec7ce01a1614c81e04ddd7e909a88419d'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xe0c6fbeec7ce01a1614c81e04ddd7e909a88419d'
  min: 1
  says: 'The owner has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: verify (MomocoNFT.sol:211) recovers vs stored signer, no 1271; purchaseWhitelist needs public start 0, it is set; owner can updatePublicSale and updateSigner"
  claims: "0039e0ef1fcb02c31d7c828adaea7f9d7d147ad891a0c96900e57a3b23d49a46"
related: []
---

## What happens

MomocoNFT's whitelist sale, its only signed function, is over: the public sale start is set. The owner can reopen it; then whitelist mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [purchaseWhitelist](https://etherscan.io/address/0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4#code) runs only while the public sale start is zero and checks an ECDSA signature against the stored signer.
- [updateSigner and updatePublicSale](https://etherscan.io/address/0x10f30f4c0ae16ebc5ff761f55ae5d5611897e2b4#code) replace the signer and reopen the whitelist sale; only the owner can call them.
- The sale type is 2 (public); the owner is [0xe0c6…419d](https://etherscan.io/address/0xe0c6fbeec7ce01a1614c81e04ddd7e909a88419d), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/MomocoNFT.sol, line 208) recovers a signer on line 211 and tests it on line 211 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/MomocoNFT.sol, line 204) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: querySellType() returns 2, the public sale start (slot 13) is set, and purchaseWhitelistValidator needs it zero (line 94); the per-wallet MINT_LIMIT (slot 11) is also 0. The owner, an account without code that has sent transactions and is also the stored signer, can reopen it with updatePublicSale (line 200) and updateMintLimit (line 192); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended whitelist sale (public sale start set, mint limit zero) and the owner's setters that reopen it; migration notice and rating stand.
