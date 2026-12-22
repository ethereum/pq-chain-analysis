---
id: waltsvaultmintcontroller-f9ae8219-rotate-signer-before-migrating
format: 2
title: Walts Vault list mint refuses its signer once that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  name: WaltsVaultMintController
  code: verified
  code_url: https://etherscan.io/address/0x3bea88237da70475c530281c98186bb4a91d1e7e#code
  proxy_of: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2deda2be46f3d5aeb3fad18e6e93d53c1af15465'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the vault-list signer with setAuthorisedSigner before that key's account takes real code, if the
  sale is reopened.
evidence_level: source
checks:
- id: recover
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/utils/Signer.sol
  line: 56
  has: return ECDSAUpgradeable.recover(digest, _signedData.signature);
  says: the spot's signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/WaltsVaultMintController.sol
  line: 183
  has: 'require(getSigner(spotsDataVL) == AUTHORISED_SIGNER, "vault list: unauthorised signer");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: window
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/WaltsVaultMintController.sol
  lines:
  - 178
  - 179
  has: 'require(block.timestamp <= END_TIME_VL, "vault list: sale over");'
  says: the vault-list mint is open only inside its window
  for:
  - what
- id: cap
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/WaltsVaultMintController.sol
  line: 125
  has: 'require(MAX_AMOUNT_FOR_SALE  >= amountSold + amountTOTAL, "mint: unacceptable amount");'
  says: every mint is capped by MAX_AMOUNT_FOR_SALE
  for:
  - what
- id: setter
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/WaltsVaultMintController.sol
  lines:
  - 265
  - 266
  has: AUTHORISED_SIGNER = _signer;
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: times
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/WaltsVaultMintController.sol
  lines:
  - 293
  - 302
  has: END_TIME_VL = _endVL;
  says: the owner can reset the vault-list window
  for:
  - action
  - what
- id: maxamt
  source: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  file: contracts/WaltsVaultMintController.sol
  lines:
  - 277
  - 278
  has: MAX_AMOUNT_FOR_SALE = _amount;
  says: the owner can raise the sale cap
  for:
  - what
- id: owner
  call: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  fn: owner()(address)
  is: '0x3a36c7bbd43010331a71f6dc95f7ec4fc8e885da'
  says: the controller's owner, read through the proxy
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x3a36c7bbd43010331a71f6dc95f7ec4fc8e885da'
  min: 160
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  fn: AUTHORISED_SIGNER()(address)
  is: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  says: the stored signer key, read through the proxy
  for:
  - what
- id: endvl
  call: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  fn: END_TIME_VL()(uint32)
  is: 1683147600
  says: the vault-list window ended at 2023-05-03 21:00 UTC
  for:
  - evidence-2
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is after the window
  for:
  - evidence-2
  - what
- id: sold
  call: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  fn: amountSold()(uint16)
  is: 5960
  says: 5,960 were sold
  for:
  - evidence-2
  - what
- id: maxsale
  call: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  fn: MAX_AMOUNT_FOR_SALE()(uint16)
  is: 5960
  says: the cap is 5,960, reached
  for:
  - evidence-2
  - what
- id: controller
  call: '0x9980b3aa61114b07a7604ffdc7c7d04bb6d8d735'
  data: '0x672434820000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003a36c7bbd43010331a71f6dc95f7ec4fc8e885da00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc'
  is: 0x
  says: the Walts Vault NFT still accepts airdrop calls from this controller
  for:
  - what
- id: noerc1271
  selector: '0x3bea88237da70475c530281c98186bb4a91d1e7e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - what
- id: admin
  call: '0x2deda2be46f3d5aeb3fad18e6e93d53c1af15465'
  fn: owner()(address)
  is: '0x3a36c7bbd43010331a71f6dc95f7ec4fc8e885da'
  says: the proxy's ProxyAdmin is owned by the same owner
  for:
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
- who: r-f9ae8219, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WaltsVault mint controller EIP-1967 proxy (added for removed implementation 0x3bea8823): the
    vault-list mint accepts only an ECDSA signature from the stored authorised signer (no ERC-1271 path); the live
    owner replaces it with setAuthorisedSigner and owns the ProxyAdmin. Dormant: window ended and the 5,960 cap
    is reached, both reopenable by the owner. Holds 515 Ravendale and 35 Walts Vault NFTs that stakers take back
    without a signature. Re-rated LOW to INFORMATIONAL (migration notice). The refuter agreed with no objections;
    no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA vs AUTHORISED_SIGNER, owner setter, window closed and sold out but reopenable by the owner. Dormant PQ-17 INFORMATIONAL fits."
  claims: "795c9ef6b4efcf8c7c7cd743da9d45f6de3953eaf4cb99fc7aa8e4e0e2ca221b"
related: []
---

## What happens

Vault-list mints here need a spot signed with ECDSA by one stored signer key. The sale ended in May 2023 and sold out; the owner can reopen it and replace the key. Spots stop passing if that key's account takes real code; an EIP-7702 delegation still works.

## Evidence

- [The vault-list check](https://etherscan.io/address/0x3bea88237da70475c530281c98186bb4a91d1e7e#code) requires the ECDSA signer of a spot to equal AUTHORISED_SIGNER, which the owner sets.
- [The controller](https://etherscan.io/address/0xf9ae821914097dfb8c23d27aa2ecfc22c279afdc#readProxyContract) shows the vault-list window closed on 2023-05-03 and 5,960 of 5,960 sold.

## Reviewer notes

### Mechanism

mint (lines 114-140) calls _vaultListMint when amountVL > 0. _vaultListMint (lines 174-197) requires START_TIME_VL <= now <= END_TIME_VL, a nonce within SIGNATURE_VALIDITY, and getSigner(spot) == AUTHORISED_SIGNER; getSigner hashes the EIP-712 struct and calls ECDSAUpgradeable.recover (Signer.sol line 56), with no ERC-1271 path. On a match it airdrops Walts Vault NFTs. At the block: END_TIME_VL is 1683147600 (2023-05-03) while the block time is 1794969479, and amountSold equals MAX_AMOUNT_FOR_SALE (5960), so line 125 refuses any mint. The owner 0x3a36c7bb (an EOA with nonce 160) can reopen both with setStartEndTime and setMaxAmtForSale, and replace the key with setAuthorisedSigner. The NFT 0x9980b3aa still accepts airdrop from this controller (a call from it succeeds; from another address it reverts 'Not a Controller'). The signer 0xa4cc419d has no code and nonce 0 (never sent, presumed live). The proxy's admin is the ProxyAdmin 0x2deda2be, owned by the same owner, so the owner can also upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector and getSigner only calls ECDSA recover.
- Ruled out: path closed for good: the sale window and cap are past, but the live owner can reset both and the NFT still accepts this controller's airdrops, so the path is dormant, not closed.
- Ruled out: a rated issue: recover forwards all gas through Solidity's ecrecover, no fixed gas amount; nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: holdings: no ETH; the proxy holds 515 Ravendale and 35 Walts Vault NFTs (unpriced). Stakers take Ravendales back with unstakeRavendales/releaseRavendale, which need no signature, so the signed path is not their exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
