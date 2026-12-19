---
id: landauctionv2-6b74c588-rotate-signer-before-migrating
format: 2
title: Land auction's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  name: LandAuctionV2
  label: 'Shiba Inu: Land Auction V2'
  code: verified
  code_url: https://etherscan.io/address/0x6b74c5885d2e08efd80164965f8df002608ebffa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 740
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  lines:
  - 627
  - 629
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered ECDSA signer must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: zone
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  lines:
  - 470
  - 479
  has: require(isShiboshiZone(x, y), "ERR_NOT_IN_SHIBOSHI_ZONE");
  says: mintPrivateShiboshiZone mints a Shiboshi-zone plot after the signature check
  for:
  - what
- id: zone-stage
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  line: 474
  has: onlyStage(Stage.PrivateSale)
  says: the signed zone mint runs only in the private sale stage
  for:
  - what
- id: signer
  call: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  fn: signerAddress()(address)
  is: '0x8cf4378991ce70d501d9b1f169c3fb2c5278fc42'
  says: the stored signer key at the block
  for:
  - what
- id: signer-code
  code: '0x8cf4378991ce70d501d9b1f169c3fb2c5278fc42'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: setter
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  lines:
  - 332
  - 339
  has: signerAddress = signer;
  says: setSignerAddress, for the admin role, replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc7d0445ac2947760b3dd388b8586adf079972bf3'
  is: true
  says: the deployer holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0xc7d0445ac2947760b3dd388b8586adf079972bf3'
  min: 5000
  says: the admin account sends transactions
  for:
  - evidence-2
- id: admin-eoa
  code: '0xc7d0445ac2947760b3dd388b8586adf079972bf3'
  is: empty
  says: the admin is an account with no code
  for:
  - notes
- id: stage
  call: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  fn: currentStage()(uint8)
  is: 0
  says: 'the sale stage is Default: no mint path is open at the block'
  for:
  - evidence-2
  - what
- id: set-stage
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  lines:
  - 321
  - 330
  has: currentStage = Stage(stage);
  says: the admin sets the stage; a sale stage needs auctionV1's stage to be 0
  for:
  - what
- id: v1-stage
  call: '0x9ed0f787223ff1feb0cfb33a9207c646d182e918'
  fn: currentStage()(uint8)
  is: 0
  says: auctionV1's stage is 0, so setStage's condition for reopening a sale holds
  for:
  - what
- id: withdraw
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  lines:
  - 379
  - 384
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the admin withdraws the ETH the sale collected
  for:
  - whose
- id: public
  source: '0x6b74c5885d2e08efd80164965f8df002608ebffa'
  file: contracts/LandAuctionV2.sol
  lines:
  - 534
  - 540
  has: _mintPublicOrPrivate(msg.sender, x, y, msg.value);
  says: the public sale mints any plot with no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b74c588, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Shiba Inu''s LandAuctionV2 (verified): the private-sale mints run only when ECDSA recovers the
    stored signerAddress (_verifySigner, no ERC-1271), and setSignerAddress is admin-only; the deployer still holds
    the admin role (an account with no code, nonce 5,381). A signer that takes real code stops mints until the admin
    sets a new key: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. Dormant:
    the sale stage is closed at the block and no call in 90 days, but the admin can reopen it. The 0.41 ETH is the
    sale''s own proceeds (operator). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySigner (LandAuctionV2.sol:622-630) gates both Shiboshi-zone private mints on stored signerAddress; live admin EOA can replace it (setSignerAddress :332) and reopen the sale (setStage :321)"
  claims: "52aa1204d7bfdc2ad6085663bfcb993e67ddef3e40fdd2d1098cb5788c6b20c4"
related: []
---

## What happens

In its private sale, this land auction mints Shiboshi-zone plots only with an ECDSA signature from one stored key. If that key's account takes real code, mints fail until the admin sets a new key; an EIP-7702 delegation keeps working. The sale is closed at this block; the admin can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x6b74c5885d2e08efd80164965f8df002608ebffa#code) compares the recovered ECDSA signer with the stored signer, which setSignerAddress replaces.
- The [admin](https://etherscan.io/address/0xc7d0445ac2947760b3dd388b8586adf079972bf3), the deployer, still holds the admin role; the sale stage is closed at this block.

## Reviewer notes

### Mechanism

mintPrivateShiboshiZone and mintPrivateShiboshiZoneMulti (PrivateSale stage only) require _verifySigner(keccak256(msg.sender), signature), which recovers the signature with OpenZeppelin ECDSA over the eth-signed hash and compares it with the stored signerAddress (lines 622-630). signerAddress is 0x8cf4378991ce70d501d9b1f169c3fb2c5278fc42 at the block: no code, nonce 0. setSignerAddress (lines 332-339, DEFAULT_ADMIN_ROLE) replaces it. The deployer 0xc7d0...2bf3, an EOA with over 5,000 transactions, holds DEFAULT_ADMIN_ROLE. currentStage is 0 (Default), so no mint path is open; setStage (admin) can set PrivateSale again because auctionV1's stage is 0. The contract holds 0.41 ETH of sale proceeds that only the admin can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySigner only compares the ECDSA result (lines 622-630).
- Ruled out: path closed for good: the stage is Default, but the live admin can call setStage(2), whose only condition (auctionV1 stage 0) holds at the block.
- Ruled out: a direct path: in the public sale stage mintPublic mints any plot, Shiboshi zone included, with no signature (lines 534-540); the private-sale zone mints have none.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with all gas forwarded; the scanner found no constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
