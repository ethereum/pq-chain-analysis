---
id: headdao-f62c6a8e-signed-shortcut-lost
format: 2
title: HeadDAO NFT holders lose relayed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  name: HeadDao
  code: verified
  code_url: https://etherscan.io/address/0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9#code
  copies: 1
  admin: '0xf2018871debce291588b4034dbf6b08dfb0ee0dc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 80
impact: liveness
action: Tell holders whose accounts will take real code to transfer and approve by direct call, not by signed relayed
  call.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify accepts the user only when ecrecover of the typed hash returns that address, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 17
  has: if (msg.sender == address(this)) {
  says: on a self-call the acting user is the appended address
  for:
  - what
- id: direct
  source: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 21
  - 23
  has: sender = payable(msg.sender);
  says: on a direct call the acting user is msg.sender, so the same functions work without a signature
  for:
  - action
  - justification
  - what
- id: owner-only
  source: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: only a token's holder or its approved operator moves it, so the tokens at stake are the holders'
  for:
  - what
  - whose
- id: supply
  call: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens exist
  for:
  - whose
- id: cap
  call: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  fn: totalCount()(uint256)
  is: 10000
  says: the mint cap is reached
  for:
  - notes
- id: safe-balance
  call: '0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2018871debce291588b4034dbf6b08dfb0ee0dc'
  is: 1
  says: the owner holds 1 of the 10,000 tokens; the rest are other holders'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f62c6a8e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HeadDAO NFT: executeMetaTransaction checks the holder''s signature with ECDSA only, with no ERC-1271
    path and no pause; direct approve and transferFrom still work. Confirmed INFORMATIONAL PQ-19, live. whose users:
    only a holder or approved operator moves a token, 10,000 exist, and the owner Safe holds 1. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:96-104) is ecrecover-only with no guard; msgSender falls back to msg.sender (ContentMixin.sol:21-23), so direct ERC721 calls remain; relay live"
  claims: "c30963c68c75a109ea70d635f4d7b14999d1b7bcdc5f3566b2df9bd4f61513fd"
related: []
---

## What happens

HeadDAO NFT holders can transfer or approve tokens through a relayed call they sign with ECDSA; no ERC-1271 path exists. The relay has no pause and is live. A holder whose account takes real code loses it; direct calls keep working, and an EIP-7702 delegation still signs.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xf62c6a8e7bcdc96cda11bd765b40afa9ffc19ab9#code) runs a call for a user only if ecrecover returns that user's address.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash from the user's nonce, requires verify() to return true, bumps the nonce and calls the contract itself with the user's address appended. verify (lines 89-105) compares the user with ecrecover only; there is no other guard (no pause, window or allow-list). ContentMixin.msgSender (lines 5-25) reads the appended address on a self-call and msg.sender otherwise, so transferFrom, safeTransferFrom, approve and setApprovalForAll (ERC721.sol, lines 111-183) work the same by direct call. The relayed self-call carries no ETH, so mintHead cannot be paid through it; the collection is sold out (totalSupply 10000 of totalCount 10000).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verify has none (lines 89-105); the check is ECDSA only, not ECDSA-then-ERC-1271.
- Ruled out: a pause or window on the relay: executeMetaTransaction has no guard besides the signature and nonce.
- Ruled out: owner functions through the relay: the owner is a Safe proxy (a contract), which cannot sign with ECDSA today, and calls them directly.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all remaining gas; the dossier lists no replay.
- Ruled out: the contract holds token 1291 of its own collection and no ETH; this card makes no claim about its holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
