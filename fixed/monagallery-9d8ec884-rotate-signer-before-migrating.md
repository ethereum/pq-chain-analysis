---
id: monagallery-9d8ec884-rotate-signer-before-migrating
format: 2
title: MonaGallery sales stop once its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Sales stop once the owner's account takes real code; the owner can hand the contract to a new key,
  even after.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  name: MonaGallery
  code: verified
  code_url: https://etherscan.io/address/0x9d8ec88458f12ab0bb100e26428487caa38a5585#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that stays without real code, and move listed NFTs and approvals to it, before
  the owner migrates.
evidence_level: source
checks:
- id: recover
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/MonaGallery/MonaArtClubGallery.sol
  line: 29
  has: address recoveredAddress = messsageHash.toEthSignedMessageHash().recover(signature);
  says: buyNFT recovers the listing's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/MonaGallery/MonaArtClubGallery.sol
  line: 30
  has: require(recoveredAddress == contractOwner, "Invalid address intercations");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: from
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/MonaGallery/MonaArtClubGallery.sol
  line: 55
  has: IERC721(tokenContract).safeTransferFrom(contractOwner, msg.sender, tokenId);
  says: the NFT moves from the owner's wallet to the buyer
  for:
  - action
  - evidence-1
  - what
- id: ozrecover
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/ECDSA.sol
  lines:
  - 156
  - 158
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover and treats a zero result as an invalid signature
  for:
  - what
- id: rotate
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/Ownable.sol
  lines:
  - 60
  - 62
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: the owner can set a new owner
  for:
  - action
  - evidence-2
  - justification
- id: rotatecall
  call: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
  is: 0x
  says: transferOwnership called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  fn: owner()(address)
  is: '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
  is: 568
  says: the owner has sent 568 transactions
  for:
  - evidence-2
  - what
- id: approval
  call: '0x4fd2141669fa8bd0d71da846ee0e73245f944b3e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
  - '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  is: false
  says: the owner has not approved the gallery on this collection at the block
  for:
  - what
- id: norenounce
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/Ownable.sol
  lines:
  - 52
  - 54
  has: _transferOwnership(address(0));
  says: renounceOwnership sets the owner to zero
  for:
  - notes
- id: no1271
  selector: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the gallery never asks a signer through ERC-1271
  for:
  - notes
- id: ownerfns
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/MonaGallery/MonaArtClubGallery.sol
  lines:
  - 61
  - 86
  has: function withdraw() external onlyOwner {
  says: the owner functions cancel listings and rescue tokens or ETH; none sells to a buyer
  for:
  - notes
- id: payouts
  source: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  file: contracts/MonaGallery/MonaArtClubGallery.sol
  lines:
  - 44
  - 51
  has: 'call{value: artistAmount, gas: 3000}'
  says: the fixed gas amounts are on ETH payouts
  for:
  - notes
- id: f5
  code: '0xaf2992d490e78b94113d44d63e10d1e668b69984'
  is: empty
  says: the first fixed payee has no code
  for:
  - notes
- id: mona
  code: '0x077b813889659ad54e1538a380584e7a9399ff8f'
  is: empty
  says: the second fixed payee has no code
  for:
  - notes
- id: tx1
  tx: '0xf4a8673ef2acf46bbd4be1168081abb6f4228b606bd415519f8188a484bc1690'
  to: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  ok: false
  says: a buy call in May 2022 failed
  for:
  - notes
- id: tx2
  tx: '0x4486f81acfa03aa7a9782215ccff1fd6743d5740f49c8ea923850d69b9ae943c'
  to: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  ok: false
  says: a second buy call in May 2022 failed
  for:
  - notes
- id: rotateafter
  call: '0x9d8ec88458f12ab0bb100e26428487caa38a5585'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6'
  override:
    '0xa9698fb73f564243eb9be085a4ed3e76b98e08f6':
      code: '0x00'
  is: 0x
  says: with real code at the owner's account, transferOwnership from it still succeeds
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9d8ec884, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''must hand over its key before moving to real code'' is false; onlyOwner checks msg.sender,
    so the owner can call transferOwnership after migrating too (e.g. ''MonaGallery''s sales stop if its owner''s
    account takes real code''); what-3/rule 7: the card does not say in words whether sales are live or dormant;
    approval is read on one collection only, so it should say so as a question and stay a candidate (the card was
    edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 candidate (open: live or dormant, owner approvals not enumerable through the gateway); refuter''s
    title objection applied: owner can hand over even after migrating'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyNFT requires ECDSA recover == owner() (MonaArtClubGallery.sol:29-30), no 1271 path, owner EOA live; transferOwnership call from owner succeeds with or without code"
  claims: "dbe83eb10a6da8a04f67bbe502a38e3a0017cec8a4894b695d355ad93c45bbfc"
related: []
---

## What happens

It sells the owner's NFTs for ETH against listings the owner signs with ECDSA. Once the owner's account takes real code, its listings fail; an EIP-7702 delegation still works. The owner's key is live; on the one collection read, the gallery lacks approval, which the owner can give.

## Evidence

- [buyNFT](https://etherscan.io/address/0x9d8ec88458f12ab0bb100e26428487caa38a5585#code) recovers the listing's signer with ECDSA, requires the owner, then moves the NFT out of the owner's wallet.
- [transferOwnership](https://etherscan.io/address/0x9d8ec88458f12ab0bb100e26428487caa38a5585#code) lets the owner, an account without code that has sent 568 transactions, hand the contract to a new key.

## Reviewer notes

### Mechanism

buyNFT (lines 17-58) rejects a listing signature already used or cancelled, hashes the listing, recovers the signer with ECDSA (line 29) and requires it to equal owner() (line 30). It then checks the expiry and the price, pays the artist and two fixed payees, and calls safeTransferFrom from the owner to the buyer (line 55), so the owner must hold the NFT and approve the gallery on its collection. The ECDSA library returns an error when ecrecover yields zero (lines 156-158). transferOwnership (Ownable lines 60-63) sets a new owner; a call from the owner at the block succeeds. renounceOwnership (line 52-54) would set the owner to zero. On the collection 0x4fd2141669fa8bd0d71da846ee0e73245f944b3e, isApprovedForAll(owner, gallery) is false at the block. Buy calls in May 2022 failed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the isValidSignature(bytes32,bytes) selector is absent from the runtime code.
- Ruled out: a direct sale without a signature: the owner functions cancelListing, transferNFT, transferERC20 and withdraw (lines 61-86) do not sell to a buyer.
- Ruled out: a fixed gas amount on the recovery: the 3,000 and 2,300 gas amounts (lines 44-51) are ETH payouts, and the two fixed payees have no code at the block.

### Questions

- Which collections has the owner approved this gallery on at the block (ApprovalForAll events from the owner naming the gallery)? Only 0x4fd2141669fa8bd0d71da846ee0e73245f944b3e was read, so whether sales are live or dormant is not settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
