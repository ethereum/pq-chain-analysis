---
id: flufdynamicmarketplace-cff8b97b-rotate-signer-before-migrating
format: 2
title: 'FLUFDynamicMarketplace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The current sale is out of stock at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  name: FLUFDynamicMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xcff8b97bd9c075d93822285ecd4a56a536926b6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20e94a288b73ad70bf5001def9879911becbd7a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 105
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  file: contracts/FLUFDynamicMarketplace.sol
  line: 88
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  file: 'FLUFDynamicMarketplace.sol'
  line: 176
  has: 'require(hasStock(saleNonce) == true, "Out of stock");'
  says: 'publicMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  fn: 'hasStock(uint256)(bool)'
  args: ['2']
  is: false
  says: 'hasStock at the block: publicMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  file: 'FLUFDynamicMarketplace.sol'
  lines: [71, 77]
  has: 'function listNewSale('
  says: 'the owner can list a new stocked sale with listNewSale'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  fn: 'owner()(address)'
  is: '0x20e94a288b73ad70bf5001def9879911becbd7a1'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-sale-nonce
  call: '0xcff8b97bd9c075d93822285ecd4a56a536926b6d'
  fn: 'saleNonce()(uint256)'
  is: 2
  says: 'the current sale is 2'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (line 105) checks the ECDSA recovery against the stored _signer, and neither 1271 selector is in the code. updateSigner (line 88) is onlyOwner, and the owner 0x20e9\u2026 is an EOA with nonce 54."
  claims: "b851f89fe369e6c3015db0a3db235c46cd911b899bc94dc356fe980e3d2daf7d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint is shut at the block (hasStock() read; FLUFDynamicMarketplace.sol:176); the owner can reopen it with listNewSale (line 71); recovery against the signer, no 1271 selector."
  claims: "f9335b45276af969866f7e653ee037a625448c92f65e3072d9338a432544d432"
related: []
---

## What happens

FLUFDynamicMarketplace's publicMint checks the stored signer's ECDSA signature and is shut at the block: the current sale has no stock left. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0xcff8b97bd9c075d93822285ecd4a56a536926b6d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xcff8b97bd9c075d93822285ecd4a56a536926b6d#code) changes the signer; only the owner can call it.
- At the block the current sale has no stock left; the owner can list a new stocked sale with [listNewSale](https://etherscan.io/address/0xcff8b97bd9c075d93822285ecd4a56a536926b6d#code).

## Reviewer notes

### Mechanism

_verify (contracts/FLUFDynamicMarketplace.sol, line 100) recovers a signer on line 105 and tests it on line 105 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/FLUFDynamicMarketplace.sol, line 88) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleNonce() is 2 and hasStock(2) is false, so publicMint reverts at line 176. The owner, an account without code that has sent transactions, can list a new stocked sale with listNewSale (line 71); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
