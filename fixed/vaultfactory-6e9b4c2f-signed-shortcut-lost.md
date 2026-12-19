---
id: vaultfactory-6e9b4c2f-signed-shortcut-lost
format: 2
title: Asset Vault bundle owners whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: The signed approval fails for an owner whose account takes real code; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2'
  name: VaultFactory
  project: non-fungible-technologies
  code: verified
  code_url: https://etherscan.io/address/0x21b346622e607fcc936a320d3ab8224fb36b3c0c#code
  proxy_of: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell bundle owners whose accounts take real code to set approvals by sending approve from their own account;
  permit stops for them.
evidence_level: source
checks:
- id: mint
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: contracts/vault/VaultFactory.sol
  lines:
  - 133
  - 136
  has: function initializeBundle(address to) external override returns (uint256) {
  says: each bundle is minted when the factory creates a vault, and its id is the vault's address
  for:
  - what
- id: supply
  call: '0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2'
  fn: totalSupply()(uint256)
  is: 3713
  says: 3,713 vault bundles are minted at the block, so the factory is in use
  for:
  - what
- id: permit-owner
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: contracts/ERC721PermitUpgradeable.sol
  line: 120
  has: if (owner != ERC721Upgradeable.ownerOf(tokenId)) revert ERC721P_NotTokenOwner(owner);
  says: the approval's named owner must be the bundle token's owner
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: contracts/ERC721PermitUpgradeable.sol
  lines:
  - 128
  - 129
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: contracts/ERC721PermitUpgradeable.sol
  lines:
  - 129
  - 131
  has: _approve(spender, tokenId);
  says: a matching signature sets the spender's approval, the same act approve performs
  for:
  - what
- id: ecrecover
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered address comes from the ecrecover precompile
  for:
  - justification
  - what
- id: direct-approve
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  lines:
  - 117
  - 124
  has: function approve(address to, uint256 tokenId) public virtual override {
  says: approve is a direct call whose caller must be the token's owner or an operator, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  selector: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the deployed code contains no ERC-1271 isValidSignature selector, so a signer's contract cannot answer for
    the signature
  for:
  - notes
- id: team
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: contracts/vault/VaultFactory.sol
  line: 18
  has: '@author Non-Fungible Technologies, Inc.'
  says: the verified source names Non-Fungible Technologies, Inc. as this code's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6e9b4c2f, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-19 migration notice on this live VaultFactory proxy (3,713
    bundles minted). Its ERC-721 permit recovers the approval''s signer with the ecrecover precompile and requires
    it to be the bundle token''s owner, so a bundle owner whose account takes real code loses the gasless approval
    while direct approve survives; no ERC-1271 in either selector form. The implementation slot at the block names
    0x21b346622e607fcc936a320d3ab8224fb36b3c0c (the bare implementation copy removed earlier), not the address the copy
    context named. No unfixed value: sweep-eligible. Both readers agree.'
- who: "reader-80"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer with ecrecover and requires it to be the token owner (ERC721PermitUpgradeable.sol:128-129); approve is the direct twin (ERC721Upgradeable.sol:117); no ERC-1271 selector."
  claims: "a6fae767ea28aebdd715625ff4635f7aff8fe2937171b31d00def5331efebf66"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: permit's recovered signer must be the token owner (ERC721PermitUpgradeable.sol:128-129) beside direct approve (ERC721Upgradeable.sol:117); paths live, 3,713 bundles minted."
  claims: "a6fae767ea28aebdd715625ff4635f7aff8fe2937171b31d00def5331efebf66"
related: []
---

## What happens

The factory mints an Asset Vault bundle per vault; 3,713 are minted. An owner approves a spender directly or gaslessly with permit, whose ECDSA-recovered signer must be the token owner. An owner whose account takes real code loses permit and approves directly; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x21b346622e607fcc936a320d3ab8224fb36b3c0c#code) recovers the approval's signer with ECDSA and requires it to be the token's owner.
- [approve](https://etherscan.io/address/0x21b346622e607fcc936a320d3ab8224fb36b3c0c#code) is the direct call beside it: the caller must be the token's owner or an operator.

## Reviewer notes

### Mechanism

permit (ERC721PermitUpgradeable.sol, lines 110-132) checks the deadline, requires the owner named in the signature to be ownerOf(tokenId) (line 120), recovers the signer with ECDSAUpgradeable.recover (line 128), which calls the ecrecover precompile (ECDSAUpgradeable.sol, line 169), and reverts unless the recovered address is the named owner (line 129); a match sets the spender's approval (line 131), the same approval approve sets. approve (ERC721Upgradeable.sol, lines 117-124) is a direct call: the caller must be the token's owner or an operator, with no signature. initializeBundle (VaultFactory.sol, lines 133-136) creates a vault clone and mints the bundle whose id is the vault's address; the factory's token is Asset Vault (AV). The address is an ERC-1967 proxy whose implementation slot names 0x21b346622e607fcc936a320d3ab8224fb36b3c0c (14,253 bytes, verified), a UUPS VaultFactory whose _authorizeUpgrade needs ADMIN_ROLE (VaultFactory.sol, line 71). At block 26,438,999 the factory has minted 3,713 bundles (totalSupply).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit code compares the recovered address only (lines 128-129), and the deployed code contains no isValidSignature selector.
- Ruled out: any other signed path: the implementation's verified sources contain one recovery call, in permit (line 128); no other ecrecover and no isValidSignature anywhere in them.
- Ruled out: dormancy: the factory's source has no pause and 3,713 bundles are minted at the block, so both approval paths are live in the code.
- Ruled out: a replay or a fixed gas amount: the dossier lists no replay of a transaction against this factory and no fixed gas; the precompile call gets all remaining gas.
- Ruled out: copies: this card is the live proxy 0x6e9b4c2f…; the removed implementation 0x12c26138 (settled as not in use at its own address) and the family's other live proxy are their own rows, and the code judged here is what this proxy's implementation slot named at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
