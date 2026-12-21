---
id: soulboundnftcosigned-78242b53-rotate-signer-before-migrating
format: 2
title: NFT mints and transfers stop if its cosigning key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authority key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78242b538134890302dbfd06f5285079301776b8'
  name: SoulBoundNFTCosigned
  code: verified
  code_url: https://etherscan.io/address/0x28542941bd2a246d76a30bed8dcc95b02b4e31e5#code
  proxy_of: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8569b632a23640137c84d6f8879d4e5d776e1ee1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Install a new authority with setAuthority before the current authority account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 441
  - 443
  has: if (signer != authority) revert SoulBoundNFTCosigned__InvalidSignature();
  says: mint recovers the signer and reverts unless it is the stored authority
  for:
  - evidence-1
  - justification
  - what
- id: claimsig
  source: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 761
  - 763
  has: address signer = digest.recover(signature);
  says: claims recover the signer and compare it with the authority
  for:
  - evidence-1
  - what
- id: xfersig
  source: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 547
  - 552
  has: if (signer != authority) revert SoulBoundNFTCosigned__InvalidSignature();
  says: a cosigned transfer moves a holder's token only with the authority's signature
  for:
  - evidence-1
  - what
  - whose
- id: direct
  source: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 863
  - 864
  has: function transferFrom(address, address, uint256) public pure override {
  says: the standard transferFrom always reverts
  for:
  - what
  - whose
- id: ecrecover
  source: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is plain ecrecover
  for:
  - what
- id: setter
  source: '0x28542941bd2a246d76a30bed8dcc95b02b4e31e5'
  file: src/SoulBoundNFTCosigned.sol
  lines:
  - 210
  - 214
  has: function setAuthority(address newAuthority_) external onlyOwner {
  says: the owner can replace the authority key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x78242b538134890302dbfd06f5285079301776b8'
  fn: owner()(address)
  is: '0x8569b632a23640137c84d6f8879d4e5d776e1ee1'
  says: the owner that can call setAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x8569b632a23640137c84d6f8879d4e5d776e1ee1'
  min: 162
  says: the owner has sent transactions
  for:
  - notes
- id: authority
  call: '0x78242b538134890302dbfd06f5285079301776b8'
  fn: authority()(address)
  is: '0x3708b857e48f4b70987cdcedd9a7f072a7fe846b'
  says: the authority key at the block
  for:
  - notes
- id: authcode
  code: '0x3708b857e48f4b70987cdcedd9a7f072a7fe846b'
  is: empty
  says: the authority account has no code at the block
  for:
  - notes
- id: paused
  call: '0x78242b538134890302dbfd06f5285079301776b8'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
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
- who: r-78242b53, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SoulboundNFTCosigned proxy: mints, claims and cosigned transfers need an ECDSA signature from the
    stored authority; the live owner (162 txs) can replace it with setAuthority and can upgrade (UUPS). PQ-17 migration
    notice, INFORMATIONAL. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored authority key replaceable by a live owner, a migration notice at INFORMATIONAL."
  claims: "422b548802aaf730230b0b7d2fb3306ff4aab91177ac588b77417db9273e7482"
related: []
---

## What happens

This soulbound NFT mints, claims and moves tokens only with an ECDSA signature from one stored authority key; plain transfers always revert. If that key's account moves to real code, these calls fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x28542941bd2a246d76a30bed8dcc95b02b4e31e5#code) recovers the signer with ECDSA and reverts unless it is the stored authority; claims and transfers do the same.
- [setAuthority](https://etherscan.io/address/0x28542941bd2a246d76a30bed8dcc95b02b4e31e5#code) lets the [owner](https://etherscan.io/address/0x8569b632a23640137c84d6f8879d4e5d776e1ee1) replace the authority key.

## Reviewer notes

### Mechanism

The proxy runs SoulBoundNFTCosigned. mint, mintBatch, _claim (both claim functions), transferFromCosigned, safeTransferFromCosigned, transferBatchCosigned, safeTransferBatchCosigned and mintAndTransferBatchCosigned each hash an EIP-712 struct with the per-address nonce, recover the signer with OpenZeppelin ECDSA (ecrecover) and revert with InvalidSignature unless it equals the stored authority (lines 441-443, 761-763, 547-549, 690). The standard transferFrom and safeTransferFrom overrides always revert (lines 863-873), so non-claim tokens move only through the cosigned functions; claim tokens never move. setAuthority (lines 210-217, onlyOwner) replaces the authority with any non-zero address. At the block the authority is 0x3708b857e48f4b70987cdcedd9a7f072a7fe846b, an account with no code and nonce 0 (never sent a transaction; it only signs off chain); the owner is 0x8569b632a23640137c84d6f8879d4e5d776e1ee1, an account with no code and 162 transactions. The contract is not paused; 2 of 1,000 claim slots are used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: the contract has no isValidSignature call; every check compares the ecrecover result with authority.
- Ruled out: a path without the authority's signature to mint or move tokens: none in the source; the owner can only replace the authority or upgrade the implementation (UUPS, onlyOwner).
- Ruled out: a dead owner: owner() is an account with no code and 162 transactions at the block.
- Ruled out: a paused or unset contract: paused() is false and authority is set at the block.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA calls ecrecover with all gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
