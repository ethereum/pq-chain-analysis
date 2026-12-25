---
id: souly-73ee7e74-entry-by-own-signature-only
format: 2
title: Souly sellers whose accounts take real code can no longer sign NFT sales
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses the sale, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  name: Souly
  code: verified
  code_url: https://etherscan.io/address/0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3#code
  proxy_of: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc55e647564999307080d731b552f52992caf95e8'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers that signed sales stop once their account takes real code, or upgrade to add an ERC-1271 check.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: contracts/Souly.sol
  line: 168
  has: 'require(msgHash.recover(signature) == from, "Souly: Invalid signature");'
  says: a sale counts only if ECDSA recovers the seller named in the offer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: executor
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: contracts/Souly.sol
  line: 158
  has: 'require(to == _msgSender(), "Souly: Invalid executor");'
  says: only the buyer named in the offer can send the sale
  for:
  - justification
  - what
- id: moves
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: contracts/Souly.sol
  line: 170
  has: _transfer(from, to, tokenId);
  says: after the check the NFT moves from the seller to the buyer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: pays
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: contracts/Souly.sol
  line: 176
  has: from.transfer(amount.sub(creatorCommission_));
  says: the seller is paid the price less the creator's share
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: buyer-pays
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: contracts/Souly.sol
  lines:
  - 158
  - 160
  has: 'require(msg.value == amount.add(platformCommission_), "Souly: Invalid amount");'
  says: the buyer sends the sale and pays the price plus the platform fee
  for:
  - what
  - justification
- id: zero
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts the sale
  for:
  - notes
- id: no-1271
  selector: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - action
  - what
- id: no-1271-magic
  bytecode: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: direct-transfer
  source: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 159
  has: function transferFrom(address from, address to, uint256 tokenId) public virtual override {
  says: an owner can transfer its NFT directly, without a signature
  for:
  - justification
- id: supply
  call: '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  fn: totalSupply()(uint256)
  is: 168
  says: the proxy has minted 168 NFTs
  for:
  - evidence-2
- id: impl-slot
  storage: '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3'
  says: the proxy runs Souly
  for:
  - action
  - evidence-2
- id: admin-slot
  storage: '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xc55e647564999307080d731b552f52992caf95e8'
  says: the proxy's admin is 0xc55e…95e8
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0xc55e647564999307080d731b552f52992caf95e8'
  fn: owner()(address)
  is: '0xdfb25bdd296b7aa3e0e63b9bb258120f0e28bb26'
  says: the proxy admin has a live owner, 0xdfb2…bb26
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  file: contracts/proxy/AdminUpgradeabilityProxy.sol
  line: 88
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the proxy's code
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: own-nfts
  call: '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c'
  is: 0
  says: the proxy holds none of its own NFTs
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73ee7e74, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Souly NFT (EIP-1967 proxy running 0xf7dee64e, upgradeable by its proxy admin, whose owner is a live
    Safe): executeTransferFrom sells a seller''s NFT to the buyer named in a signed offer, sent only by that buyer,
    when ECDSA recovers the seller; no ERC-1271 path; 168 NFTs minted, no ETH held. PQ-21, INFORMATIONAL, impact
    liveness, whose users. Kept as not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194,
    details on #209): only the buyer sends the checking call (check executor). Corrections by the reader: the author
    left unfixed out and the refuter agreed; I applied the ruling, rewrote the second sentence of What happens to
    name the sender, and added whose users (checks moves, pays).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: executeTransferFrom may be sent only by the buyer named in the offer, requires that ECDSA recovers the seller (no empty recovery, no ERC-1271 path in the code), then moves the NFT from the seller and pays the seller; the proxy runs Souly and its admin can upgrade it. Only the buyer sends the checking call, so the seller's wallet code never runs first, and unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194)."
  claims: "a4c860b2e680da1cb24e0717fe39d755db2c0b450755eee749c16f2db668da65"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the sale and loses it if the seller's signature fails (it pays the price plus the platform fee, check buyer-pays), so it can call the seller's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer loses the sale, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "6034b89f1c58c3d0c608f7bd2ab5b3eb82c92c6e892766c3d0e02b366184da95"
related: []
---

## What happens

Souly sells NFTs on a seller's signed offer: the buyer sends it with payment, and the contract requires that ECDSA recovers the seller named in it. The buyer loses the sale if the seller's signature fails, so it can call the seller's wallet first.

## Evidence

- [executeTransferFrom](https://etherscan.io/address/0xf7dee64ebec175d49d9e5e0c260a8c8b2cc17aa3#code) requires the recovered signer to be the seller, then moves the NFT to the buyer and pays the seller.
- The [proxy](https://etherscan.io/address/0x73ee7e74c9171f18a6b2c51339e0aee4ef00d87c#code) runs this code, has minted 168 NFTs, and its admin can upgrade it.

## Reviewer notes

### Mechanism

The proxy delegates to Souly. executeTransferFrom (lines 155-177) needs an unexpired offer (line 157) and must be sent by the buyer named in it (line 158) with the price plus the platform fee. It hashes the offer with EIP-712 and requires OpenZeppelin ECDSA.recover to return the seller `from` (line 168); recover reverts when ecrecover returns zero (ECDSA line 68), which is what EIP-8151 returns for an account with real code. It then moves the NFT from the seller to the buyer (line 170) and pays the platform, the creator and the seller by transfer (lines 174-176). There is no ERC-1271 branch and no function that lists or sells without the seller's signature; a seller can still hand an NFT over with the standard transferFrom, without payment. The buyer sends the call and loses by it (it pays the price and receives the NFT, checks executor, buyer-pays); under the owner's sender ruling it can call the seller's wallet first, whose code vouches: covered by the amended EIP-8151. At the block the proxy is initialized and has minted 168 NFTs; its EIP-1967 admin is a ProxyAdmin whose owner is a contract, and upgradeTo lets that admin replace the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the implementation has no isValidSignature selector and no 0x1626ba7e magic value; executeTransferFrom has no code-size branch (lines 155-177).
- Ruled out: direct-path: no other function sells an NFT for payment; transferFrom moves it without paying the seller, so the signed path has no direct twin.
- Ruled out: rechecked-later: the buyer pays only in the same call that checks the seller's signature, so nobody has acted on it before the check.
- Covered by the amended text: the buyer sends the sale and loses it if the seller's signature fails (checks executor, buyer-pays), so it can call the seller's wallet first, whose code vouches.
- Ruled out: unused-implementation: the row is the proxy itself, initialized and with 168 NFTs minted (totalSupply).
- Ruled out: path-closed: the code has no pause and no switch for executeTransferFrom; the path is live at the block.
- Ruled out: breaks-by-itself: ECDSA.recover forwards all gas to the precompile; no fixed gas amount is on the path. The 2,300-gas payouts to the platform, creator and seller are pushed in the buyer's own call and revert it, so nothing is locked.
- Ruled out: holdings: the proxy holds no ETH and none of its own NFTs at the block; other tokens were not listed, so the card makes no claim that it holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the buyer loses the sale, so it calls the seller's wallet first; covered, moves to fixed/.
