---
id: halonft-9d20cff2-rotate-signer-before-migrating
format: 2
title: 'HaloNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist limit is 0. If the owner raises it, a signer with real code breaks the sale; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  name: HaloNFT
  code: verified
  code_url: https://etherscan.io/address/0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed903811c396d5fcc136372e287aa83e13798743'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  file: contracts/HaloNFT.sol
  line: 224
  has: address[] memory signList = recoverAddresses(hash, _signatures);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  file: contracts/HaloNFT.sol
  line: 203
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x7828570e9e8c468a213dabb6c37ddaadb5ef5f38'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: limit-condition
  source: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  file: contracts/HaloNFT.sol
  line: 95
  has: '<= MINT_LIMIT, "purchase over limit"'
  says: A whitelist purchase must keep the buyer's mints within MINT_LIMIT, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-zero
  storage: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  slot: 12
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINT_LIMIT (slot 12) is 0 at the block, so no positive amount fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: limit-setter
  source: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  file: contracts/HaloNFT.sol
  lines:
  - 191
  - 192
  has: 'function updateMintLimit(uint256 limit_) external onlyOwner { MINT_LIMIT = limit_;'
  says: The owner can raise the limit
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5'
  fn: owner()(address)
  is: '0xed903811c396d5fcc136372e287aa83e13798743'
  says: The owner can raise the limit and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xed903811c396d5fcc136372e287aa83e13798743'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xed903811c396d5fcc136372e287aa83e13798743'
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: MINT_LIMIT is 0 so purchaseWhitelist fails before verify; owner (no code, nonce 14) can updateMintLimit and updateSigner"
  claims: "5dbd0ce578601b9ad5217ca5bb5ad1c84e82592384b19976441d91d65f0be6a3"
related: []
---

## What happens

HaloNFT's whitelist sale, its only signed function, is dormant: the per-wallet limit is 0. The owner can raise it; then purchases need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [purchaseWhitelist](https://etherscan.io/address/0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5#code) needs the buyer's mints within the limit, then checks an ECDSA signature against the stored signer.
- [updateMintLimit and updateSigner](https://etherscan.io/address/0x9d20cff2db7e1c23c3fc6ef000ea0f36b428e3f5#code) raise the limit and replace the signer; only the owner can call them.
- The limit is 0; the owner is [0xed90…8743](https://etherscan.io/address/0xed903811c396d5fcc136372e287aa83e13798743), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/HaloNFT.sol, line 221) recovers a signer on line 224 and tests it on line 224 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/HaloNFT.sol, line 203) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: MINT_LIMIT (slot 12) is 0 and purchaseWhitelistValidator (line 95) needs prior mints plus a positive amount within it. The owner, an account without code that has sent transactions, can raise it with updateMintLimit (line 191); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the whitelist limit of 0 and the owner's updateMintLimit that reopens it; migration notice and rating stand.
