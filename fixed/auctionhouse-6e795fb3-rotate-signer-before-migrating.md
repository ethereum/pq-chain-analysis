---
id: auctionhouse-6e795fb3-rotate-signer-before-migrating
format: 2
title: Allowlist mint stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e795fb3560db6086333bac42b73a91550876311'
  name: AuctionHouse
  project: wildxyz
  code: verified
  code_url: https://etherscan.io/address/0x6e795fb3560db6086333bac42b73a91550876311#code
  copies: 2
  family: a6dde293327c6cf5258c7a6f97c3f04a
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the allowlist signer with setAllowlistSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  line: 498
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: the allowlist signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  line: 500
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must equal the stored allowlistSigner
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  lines:
  - 544
  - 546
  has: require(group > 0, 'Not allowed');
  says: an allowlist mint without a valid signature or Oasis pass is refused
  for:
  - what
- id: signer
  call: '0x6e795fb3560db6086333bac42b73a91550876311'
  fn: allowlistSigner()(address)
  is: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  says: one signer key is stored
  for:
  - what
- id: signercode
  code: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: rotate
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  lines:
  - 364
  - 366
  has: allowlistSigner = _signer;
  says: setAllowlistSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyadmin
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  line: 138
  has: 'require(msg.sender == admin, ''AuctionHouse: only admin permitted.'');'
  says: admin functions are callable by the stored admin
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x6e795fb3560db6086333bac42b73a91550876311'
  fn: admin()(address)
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: the admin that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  min: 1627
  says: the admin has sent at least 1,627 transactions
  for:
  - evidence-2
  - justification
  - what
- id: end
  call: '0x6e795fb3560db6086333bac42b73a91550876311'
  fn: allowListEndDateTime()(uint256)
  is: 1686849245
  says: the allowlist window ended on 2023-06-15
  for:
  - what
- id: supply
  call: '0x6e795fb3560db6086333bac42b73a91550876311'
  fn: allowlistSupply()(uint256)
  is: 0
  says: no allowlist supply is left
  for:
  - what
- id: nft
  call: '0x6e795fb3560db6086333bac42b73a91550876311'
  fn: nft()(address)
  is: '0xa24b07549d71b7bf63f2e9375fe420aea436f349'
  says: the NFT this house mints
  for:
  - notes
- id: nftsupply
  call: '0xa24b07549d71b7bf63f2e9375fe420aea436f349'
  fn: totalSupply()(uint256)
  is: 100
  says: 100 tokens are minted
  for:
  - what
- id: nftmax
  call: '0xa24b07549d71b7bf63f2e9375fe420aea436f349'
  fn: maxSupply()(uint256)
  is: 100
  says: the NFT's maximum supply is 100
  for:
  - what
- id: setend
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  lines:
  - 427
  - 428
  has: allowListEndDateTime = _newAllowListEndDateTime;
  says: the admin can move the allowlist end
  for:
  - evidence-2
  - what
- id: setsupply
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  lines:
  - 373
  - 374
  has: allowlistSupply = _allowlistSupply;
  says: the admin can reset the allowlist supply
  for:
  - evidence-2
  - what
- id: setnft
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  lines:
  - 369
  - 370
  has: nft = _nft;
  says: the admin can point the house at another NFT
  for:
  - evidence-2
  - what
- id: team
  source: '0x6e795fb3560db6086333bac42b73a91550876311'
  file: contracts/artist/common/AuctionHouse.sol
  line: 3
  has: // The Wildxyz AuctionHouse.sol
  says: the verified source names Wildxyz as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6e795fb3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wild auction house: allowlist mints need an ECDSA signature from one stored signer key (no code
    at the block, no ERC-1271 path). Nothing breaks unless that key holder moves its account to code, so it is a
    migration notice: LOW to INFORMATIONAL, PQ-17. The sale is closed at the block, but the admin EOA (1,627 transactions)
    can reopen it and can replace the signer with setAllowlistSigner, which is the action. Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "72b4c8bb0f92d6d4549a9a4083c46f8088f1bbe7f6024269461c61611480ecd8"
related: []
---

## What happens

Allowlisted buyers mint here with an ECDSA signature from one stored signer key. If that key's account takes real code, the signatures stop verifying; an EIP-7702 delegation keeps working. The sale is closed: its window ended in June 2023 and the NFT is minted out, but the admin can reopen it.

## Evidence

- [verifySignature](https://etherscan.io/address/0x6e795fb3560db6086333bac42b73a91550876311#code) recovers the signer with ECDSA and accepts only the stored allowlistSigner.
- The [admin](https://etherscan.io/address/0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9) replaces the signer with setAllowlistSigner and can reset the window, supply and NFT.

## Reviewer notes

### Mechanism

allowlistMint calls _allowlistMint, which calls checkAllowlist (line 544). A requester without an Oasis pass gets group 2 only when verifySignature (lines 492-504) recovers, with ECDSA over keccak(requester, this contract) as an eth-signed message, the stored allowlistSigner; otherwise group 0 and 'Not allowed' (line 546). setAllowlistSigner (lines 364-366, onlyAdmin, line 138) replaces the signer. At block 26,438,999 the signer 0xa8ea...fb91 is an account with no code and nonce 0; the admin 0x9daf...f7f9, also the owner, has sent 1,627 transactions. The allowlist window ended 2023-06-15 (allowListEndDateTime 1686849245), allowlistSupply is 0 and the NFT has totalSupply 100 of maxSupply 100, so the signed path is dormant; the admin can reset the window (setAllowListEndDateTime), the supply (setAllowlistSupply) and point the house at a new NFT (set721ContractAddress), so it is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (lines 492-504).
- Ruled out: a direct path for the same buyers: the Oasis-pass branch and allowlistMintDelegated (empty signature) serve only Oasis holders; the allowList mapping the admin sets is not read by checkAllowlist (lines 509-523).
- Ruled out: a gas limit fixed on the recovery: the library recovery is used; the only fixed gas (30,000, line 633) is an ETH refund to bidders, not a recovery.
- Ruled out: a closed path: the window, supply and NFT are admin settings and the admin has sent transactions, so the path can reopen.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
