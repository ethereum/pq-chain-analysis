---
id: nftdrop-33d8e773-fixed-signer
format: 2
title: NFT drop claims stop once its owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claimers send the owner's voucher and can't make that key vouch; nothing replaces it, but the owner
  can move the NFTs.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  name: NftDrop
  code: verified
  code_url: https://etherscan.io/address/0x33d8e7737df050f9673966f3cdc306a440045a1f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfa812f8c0b6ac8f71f213da6641e3ff9cd1b52b8'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the owner's account takes real code, send the NFTs out with emergencyExecute or deploy a drop whose
  signer can be replaced.
evidence_level: source
checks:
- id: recover
  source: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  file: NFTDrop.sol
  line: 70
  has: return ecrecover(prefixedHash, v, r, s);
  says: the voucher's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  file: NFTDrop.sol
  lines:
  - 44
  - 47
  has: (getSigner(address1, r, s, v) == owner),
  says: redeemNft requires the recovered signer to equal owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  file: NFTDrop.sol
  lines:
  - 51
  - 57
  has: IERC1155(nftAddress).safeTransferFrom(
  says: a passing claim transfers one unit of the drop's ERC-1155 token to the recipient
  for:
  - what
- id: owner-set
  source: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  file: NFTDrop.sol
  line: 33
  has: owner = msg.sender;
  says: owner is written in the constructor; the source has no other assignment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: emergency
  source: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  file: NFTDrop.sol
  lines:
  - 77
  - 82
  has: public onlyOwner returns (bool) {
  says: the owner can make any call from the contract, without a signature
  for:
  - action
  - justification
  - what
  - whose
- id: refused
  call: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  fn: redeemNft(address,bytes32,bytes32,uint8)()
  args:
  - '0x1111111111111111111111111111111111111122'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 27
  reverts_with: must be signed by owner
  says: a voucher not signed by the owner is refused
  for:
  - evidence-1
- id: owner-slot
  storage: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  slot: '0x0'
  is: '0x000000000000000000000000fa812f8c0b6ac8f71f213da6641e3ff9cd1b52b8'
  says: the owner at the block is 0xfa81…52b8
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xfa812f8c0b6ac8f71f213da6641e3ff9cd1b52b8'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xfa812f8c0b6ac8f71f213da6641e3ff9cd1b52b8'
  is: 11
  says: the owner has sent 11 transactions, so it is live
  for:
  - evidence-2
- id: held
  call: '0xd07dc4262bcdbf85190c01c996b4c06a461d2430'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  - '526923'
  is: '41'
  says: the drop holds 41 units of Rarible token 526923
  for:
  - evidence-2
  - what
  - whose
- id: nft
  call: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  fn: nftAddress()(address)
  is: '0xd07dc4262bcdbf85190c01c996b4c06a461d2430'
  says: the drop's NFT contract
  for:
  - evidence-2
  - what
- id: nft-id
  call: '0x33d8e7737df050f9673966f3cdc306a440045a1f'
  fn: nftTokenId()(uint256)
  is: '526923'
  says: the drop's token id
  for:
  - evidence-2
  - what
- id: nft-name
  call: '0xd07dc4262bcdbf85190c01c996b4c06a461d2430'
  fn: name()(string)
  is: Rarible
  says: the NFT contract is named Rarible
  for:
  - evidence-2
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33d8e773, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Author and refuter agree: kept as PQ-17, the owner can still take the token out.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemNft requires ecrecover of the claimer's address to equal owner, written only in the constructor; claimers send it; emergencyExecute still moves the 41 tokens"
  claims: "c446ae36bafafec2af0afd15d1d20cc7df5bf3c27609df2fbbb17f35e273587d"
related: []
---

## What happens

This drop gives one Rarible NFT to each address with a voucher signed by its owner key, which is fixed at deployment. If that account takes real code, claims are refused and claimers can't make it vouch; an EIP-7702 delegation still works. The owner can still move the 41 NFTs it holds.

## Evidence

- [redeemNft](https://repo.sourcify.dev/1/0x33d8e7737df050f9673966f3cdc306a440045a1f) requires the ECDSA signer of the claimer's address to equal `owner`, written only in the constructor.
- The [owner](https://etherscan.io/address/0xfa812f8c0b6ac8f71f213da6641e3ff9cd1b52b8) has no code and has sent 11 transactions; the drop holds 41 of Rarible token 526923.

## Reviewer notes

### Mechanism

redeemNft (NFTDrop.sol, lines 38-59) takes a recipient and (r, s, v), and getSigner (lines 61-71) recovers the signer of the prefixed hash of that recipient with ecrecover. It requires the result to equal owner, marks the recipient redeemed and transfers one unit of nftTokenId from the contract to the recipient. Anyone can send the call; the voucher names only the recipient. owner is assigned only in the constructor (line 33); no function writes it. emergencyExecute (lines 77-83), gated by msg.sender == owner, makes any call from the contract, so the owner can move the held ERC-1155 tokens without a signature, also from an account with real code. Under EIP-8151 a recovery of the owner returns nothing once its account has real code, so every voucher fails; the claimer who sends it cannot make the owner's code vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: getSigner uses ecrecover only and redeemNft has no other check (lines 44-47, 61-71).
- Ruled out: a function that replaces owner: none in the verified source; emergencyExecute calling the contract itself reaches no function that writes it.
- Ruled out: the same code at 0xde03b1b0f4d5d3ac9ada41eeb68ed9b626d82638 (same code hash): another owner (0x8a333a18b924554d6e83ef9e9944de6260f61d3b) and 0 of token 526923 at the block; its own row if any.
- Ruled out: a rated finding: nothing here fails without the owner migrating; the claimers lose only a refused claim, and the NFTs stay movable by the owner, so nobody else's funds are lost or locked for good.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
