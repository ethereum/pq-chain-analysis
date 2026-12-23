---
id: tokencollection-005ec65e-rotate-signer-before-migrating
format: 2
title: NFT collection owner must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Redemptions need the owner's ECDSA signature; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x005ec65e846c3a16c532254d1199cd1b4b8d786b'
  name: TokenCollection
  code: verified
  code_url: https://etherscan.io/address/0xdd567f6188fa04aec5ac3eb9819000b65f36fde0#code
  proxy_of: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  copies: 82
  family: e3aa1017085c91c7f378766e81d0290a
  upgradeable: 'no'
  admin: '0x62366c1bb5c900b8e74d2d1a4e6e8212348fd159'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership with transferOwnership to a key without real code before moving the owner account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: contracts/Redeemables.sol
  lines:
  - 95
  - 100
  has: .recover(signature) == signer,
  says: the redeem signature is recovered with ECDSA and must equal the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: recover uses the ecrecover builtin, with no ERC-1271 branch
  for:
  - what
- id: owner-signer
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: contracts/erc721/TokenCollection.sol
  line: 100
  has: _redeem(redeemableId, quantity, signature, owner(), proof);
  says: redeem passes the owner as the signer
  for:
  - evidence-1
  - justification
  - what
- id: notactive
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: contracts/Redeemables.sol
  line: 83
  has: require(redeemable.active, "Not active");
  says: a redeemable that is not active is refused
  for:
  - what
- id: create
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: contracts/erc721/TokenCollection.sol
  lines:
  - 55
  - 63
  has: external onlyOwner
  says: only the owner creates a redeemable
  for:
  - what
- id: mint
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: contracts/erc721/TokenCollection.sol
  lines:
  - 47
  - 53
  has: _mint(to, quantity, uri);
  says: the owner mints to any address directly, without a signature
  for:
  - what
- id: rotate
  source: '0xdd567f6188fa04aec5ac3eb9819000b65f36fde0'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 74
  - 77
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another address
  for:
  - action
  - justification
- id: count
  call: '0x005ec65e846c3a16c532254d1199cd1b4b8d786b'
  fn: totalRedeemables()(uint256)
  is: '0'
  says: no redeemable has been created
  for:
  - evidence-2
  - what
- id: redeem-reverts
  call: '0x005ec65e846c3a16c532254d1199cd1b4b8d786b'
  fn: redeem(uint256,uint256,bytes,bytes32[])()
  args:
  - 0
  - 0
  - 0x
  - []
  reverts_with: Not active
  says: redeem of redeemable 0 reverts as not active
  for:
  - what
- id: supply
  call: '0x005ec65e846c3a16c532254d1199cd1b4b8d786b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens of the collection are in supply
  for:
  - evidence-2
- id: owner
  call: '0x005ec65e846c3a16c532254d1199cd1b4b8d786b'
  fn: owner()(address)
  is: '0x62366c1Bb5c900b8E74D2D1A4E6e8212348FD159'
  says: the owner is 0x6236…d159
  for:
  - action
  - what
- id: owner-code
  code: '0x62366c1bb5c900b8e74d2d1a4e6e8212348fd159'
  is: empty
  says: the owner has no code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x62366c1bb5c900b8e74d2d1a4e6e8212348fd159'
  min: 89
  says: the owner has sent transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x005ec65e846c3a16c532254d1199cd1b4b8d786b'
  is: '0'
  says: the collection holds no ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-005ec65e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT collection clone: redeems need the owner''s ECDSA signature, no ERC-1271; the owner can hand
    over ownership first with transferOwnership. INFORMATIONAL PQ-17; dormant (no redeemable exists; the live owner
    key can create one). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem passes owner() to _redeem, which recovers with ECDSA only (Redeemables.sol 95-100); totalRedeemables 0 and Not active revert show the dormant state the card states"
  claims: "305c8aef3bc09a0d71f364f764a1ccdb87d0a1e1958893c39c375272fb3e685a"
related: []
---

## What happens

Buyers redeem tokens of this NFT collection only with the owner's ECDSA signature. The path is dormant: no redeemable exists, and the owner, an account without code, can create one. An owner with real code is refused; a delegation keeps working, and the owner can still mint directly.

## Evidence

- The [verified source](https://etherscan.io/address/0xdd567f6188fa04aec5ac3eb9819000b65f36fde0#code) recovers the redeem signature with ECDSA and requires it to be the owner's.
- At the block the [collection](https://etherscan.io/address/0x005ec65e846c3a16c532254d1199cd1b4b8d786b) has no redeemable, no tokens in supply and no ETH.

## Reviewer notes

### Mechanism

This address is a minimal clone of the NiftyKit TokenCollection implementation 0xdd56…de0. redeem (TokenCollection.sol 87-101) passes owner() as the signer to _redeem, which requires the redeemable to be active, then recovers an eth-signed hash of redeemableId plus its nonce with OpenZeppelin ECDSA (ecrecover) and requires it to equal the owner (Redeemables.sol 95-100). There is no ERC-1271 path. Redeemables exist only through the owner's createRedeemable; at the block totalRedeemables is 0, so redeem reverts with Not active for every id. The owner is an account without code (nonce 89) and can open the path with createRedeemable, or hand the role to another key with transferOwnership. The owner can also mint to anyone directly with mint, without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 82 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _redeem has none (Redeemables.sol 95-100).
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin, which forwards all gas; the dossier lists no replay.
- Ruled out: a signature checked later: the owner's signature is checked in the redeem call that uses it.
- Ruled out: closed for good: the owner is a live account without code and can create a redeemable at any time.
- Ruled out: holdings: no ETH at the block; Etherscan's ERC-20, ERC-721 and ERC-1155 transfer lists for this address are empty up to the block (a lead only). withdraw sends any ETH to the NiftyKit contract and the treasury without a signature.
- Ruled out: the 81 other addresses running this code have their own owners and state; they are not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
