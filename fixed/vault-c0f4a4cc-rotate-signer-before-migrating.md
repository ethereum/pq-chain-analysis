---
id: vault-c0f4a4cc-rotate-signer-before-migrating
format: 2
title: Loot box vault validators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Releases stop when the validator moves to real code; the owner can replace validators first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x3abba26278f78a96d10b5778ad8cd31e8d9542a1#code
  proxy_of: '0x3abba26278f78a96d10b5778ad8cd31e8d9542a1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x65ca21a83af05776d42f34d9d518e161e65dd293'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator key with addValidator and remove the old one before moving that validator's account
  to real code.
evidence_level: source
checks:
- id: release
  source: '0x3abba26278f78a96d10b5778ad8cd31e8d9542a1'
  file: contracts/Vault.sol
  lines:
  - 72
  - 85
  has: _validateSignatures(hash, signatures, requiredSignatures);
  says: release checks the signatures against the required count before paying out prizes
  for:
  - what
- id: ecdsa
  source: '0x3abba26278f78a96d10b5778ad8cd31e8d9542a1'
  file: contracts/Vault.sol
  line: 174
  has: address validator = ecrecover(hash, signatures[i].v, signatures[i].r, signatures[i].s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x3abba26278f78a96d10b5778ad8cd31e8d9542a1'
  file: contracts/Vault.sol
  lines:
  - 175
  - 184
  has: revert NotEnoughValidSignatures(counter, thresholdCount);
  says: only recovered addresses registered as validators count, and too few revert
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x3abba26278f78a96d10b5778ad8cd31e8d9542a1'
  file: contracts/Vault.sol
  line: 122
  has: function addValidator(address account, uint16 id) public onlyOwner {
  says: the owner adds validators
  for:
  - action
  - justification
- id: remove
  source: '0x3abba26278f78a96d10b5778ad8cd31e8d9542a1'
  file: contracts/Vault.sol
  line: 130
  has: function removeValidator(address account) public onlyOwner {
  says: the owner removes validators
  for:
  - action
  - justification
- id: owner
  call: '0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10'
  fn: owner()(address)
  is: '0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a'
  says: the vault's owner at the block
  for:
  - action
  - justification
- id: ownercode
  nonce: '0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a'
  is: 99
  says: the owner is a live account that has sent 99 transactions
  for:
  - action
  - justification
- id: total
  call: '0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10'
  fn: totalValidators()(uint32)
  is: '1'
  says: the vault has one validator at the block
  for:
  - what
- id: required
  call: '0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10'
  fn: getRequiredSignatures()(uint32)
  is: '1'
  says: a release needs one valid validator signature at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c0f4a4cc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault proxy (runs 0x3abba262): a prize release needs one ECDSA validator signature (one validator,
    threshold 1000 of 1000), with no ERC-1271 path. The live owner, an account without code, can swap validators
    with addValidator and removeValidator and can withdraw prizes directly. A migration notice, INFORMATIONAL, impact
    liveness. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Vault.sol:174 ecrecover and :176 registered-validator count back PQ-17; addValidator/removeValidator are onlyOwner (:122,:130); node: total 1, required 1, threshold 1000, owner has no code."
  claims: "9ed064f3b0f3b236cd71658662a853e0c638572c0af3a23410f8d0e58396ef28"
related: []
---

## What happens

This vault releases loot box prizes when enough registered validators sign the release with ECDSA; at the block it has one validator and needs one signature. A validator that moves its account to real code stops counting, so releases fail; an EIP-7702 delegation keeps working.

## Evidence

- [release](https://etherscan.io/address/0x3abba26278f78a96d10b5778ad8cd31e8d9542a1#code) recovers each signature with ecrecover and counts only registered validators.

## Reviewer notes

### Mechanism

The proxy delegates to the Vault implementation. release (Vault.sol lines 72-107) requires at least getRequiredSignatures() signatures (totalValidators * threshold / 1000), marks the loot box ids used, hashes the release with sha256 and calls _validateSignatures (lines 170-185): each signature is recovered with ecrecover and counts only when the recovered address maps to a validator id; fewer than the required count reverts. There is no ERC-1271 branch. At the block, through the proxy: totalValidators 1, threshold 1000, getRequiredSignatures 1. addValidator and removeValidator (lines 122-133) are onlyOwner; owner() is 0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a, an account without code with nonce 99. The owner can also take prizes out directly with withdrawNft and withdrawERC20 (lines 109-116), so nothing is locked if releases stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: _validateSignatures has none (lines 170-185).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards all gas.
- Ruled out: locked funds: the owner can withdraw NFTs and ERC-20 tokens directly (lines 109-116) and is a live account (nonce 99, no code).
- Ruled out: an unused implementation: this address is the proxy, initialized at storage version 3 with its own owner and validator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
