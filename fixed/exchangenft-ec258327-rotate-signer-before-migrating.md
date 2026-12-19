---
id: exchangenft-ec258327-rotate-signer-before-migrating
format: 2
title: NFT exchange owner must hand over ownership before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; it can hand ownership over first, and token trades have
  an unsigned path.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  name: ExchangeNFT
  code: verified
  code_url: https://etherscan.io/address/0xec25832718c1bce7fa9e0953d3de3f53bbc21e01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that stays an ECDSA account before moving the owner's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover builtin
  for:
  - justification
  - what
- id: cmp
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  line: 79
  has: require(messageHash.recover(signature) == owner(), "Invalid signature");
  says: the recovered signer must equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod1
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  line: 111
  has: verifySignature(nonce, _tradeAddress, _attributes, signature)
  says: buyNFTNormal carries verifySignature
  for:
  - evidence-1
  - what
- id: mod2
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  line: 174
  has: verifySignature(nonce, _tradeAddress, _attributes, signature)
  says: buyNFTETH carries verifySignature
  for:
  - evidence-1
  - what
- id: mod3
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  line: 298
  has: verifySignature(nonce, _tradeAddress, _attributes, signature)
  says: acceptOfferNFT carries verifySignature
  for:
  - evidence-1
  - what
- id: xfer
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 66
  has: _owner = newOwner;
  says: transferOwnership (onlyOwner) stores a new owner
  for:
  - action
  - evidence-3
  - justification
- id: onlyowner
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  fn: owner()(address)
  is: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  says: owner() returns 0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5
  for:
  - action
  - evidence-3
  - justification
- id: ownercode
  code: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: 144
  says: the owner has sent 144 transactions
  for:
  - evidence-3
- id: auction-nosig
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  lines:
  - 217
  - 220
  has: "uint256[4] memory _attributes\n    ) external {"
  says: auctionNFT is external, not payable, with no verifySignature modifier
  for:
  - evidence-2
  - justification
  - what
- id: auction-wl
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  line: 227
  has: whitelistAddress[msg.sender] == true
  says: auctionNFT requires the caller to be whitelisted
  for:
  - evidence-2
  - justification
  - what
- id: auction-erc20
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  lines:
  - 273
  - 277
  has: ERC20(tradeInfo.tradeAddress[2]).safeTransferFrom(
  says: auctionNFT pays the seller in the ERC-20 token from the buyer
  for:
  - evidence-2
  - what
- id: auction-sel
  selector: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  fn: auctionNFT(address[5],uint256[4])
  says: auctionNFT is in the deployed code
  for:
  - what
- id: owner-wl
  call: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  fn: whitelistAddress(address)(bool)
  args:
  - '0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5'
  is: true
  says: the owner is whitelisted
  for:
  - evidence-2
  - justification
  - what
- id: eth-payable
  source: '0xec25832718c1bce7fa9e0953d3de3f53bbc21e01'
  file: contracts/ExchangeNFT.sol
  lines:
  - 171
  - 174
  has: payable
  says: buyNFTETH is payable and carries verifySignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ec258327, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2: ''only with an ECDSA signature'' and ''those trades stop'' are too broad; auctionNFT
    lets a whitelisted address (the owner is one) settle the same ERC-20 trade or accepted offer with no signature,
    so only the buyer-submitted calls and the ETH purchase stop; the card should say so; the card should state the
    contract''s dormancy (no transactions in the 90 days to the block) rather than speak of trades as running (the
    card was edited after this answer)'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: ExchangeNFT signed purchases and accepted offers need the owner''s ECDSA signature;
    the owner can transferOwnership. Corrected after a refuter: whitelisted callers still settle token trades through
    auctionNFT without a signature; only ETH purchases have no other path. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e38a940cf68e2afe69d60a091be5165c5380ce4766e93d94c5331bd6a801b692"
related: []
---

## What happens

This NFT exchange needs its owner's ECDSA signature for token or ETH purchases and accepted offers. If the owner's account takes real code, these calls fail; an EIP-7702 delegation still works. Whitelisted callers, the owner among them, can still settle token trades unsigned; ETH sales cannot.

## Evidence

- [verifySignature](https://etherscan.io/address/0xec25832718c1bce7fa9e0953d3de3f53bbc21e01#code) requires the recovered signer to equal owner() for buyNFTNormal, buyNFTETH and acceptOfferNFT.
- [auctionNFT](https://etherscan.io/address/0xec25832718c1bce7fa9e0953d3de3f53bbc21e01#code) checks only that the caller is whitelisted and moves the buyer's tokens and the seller's NFT, with no ETH.
- [transferOwnership](https://etherscan.io/address/0xec25832718c1bce7fa9e0953d3de3f53bbc21e01#code) lets the owner, an account with no code, set a new owner, which then signs trades.

## Reviewer notes

### Mechanism

The verifySignature modifier (ExchangeNFT.sol 62-83) hashes msg.sender, nonce and the trade arrays, applies the eth_sign prefix, recovers with OpenZeppelin ECDSA.recover (which calls the ecrecover builtin, ECDSA.sol 67, forwarding all gas) and requires the result to equal owner() (line 79), then marks the nonce used. buyNFTNormal (111), buyNFTETH (174) and acceptOfferNFT (298) carry the modifier. owner() at the block is 0x26ba5ae33983ebed0ac47c5730c7554b9ef9a1a5, an account with no code. transferOwnership (Ownable.sol 63-66, onlyOwner) sets a new owner, so the owner can move signing to another key first. auctionNFT (217-288) is not payable, has no signature check, requires only a whitelisted caller (227) and moves the buyer's ERC-20 to the seller (273-277) and the seller's NFT to the buyer, so a whitelisted address (the owner is one at the block) can still settle token trades and accepted offers; buyNFTETH (166-174) is the only payable trade, so ETH purchases have no unsigned path. The contract moves buyers' and sellers' tokens and NFTs through their approvals and does not hold them: ETH 0, and the configured NFT contract's balanceOf for it is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verifySignature only compares the ecrecover result with owner() (line 79).
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin, which forwards all gas (ECDSA.sol 67).
- Ruled out: a signature that another party holds and the contract rechecks later: the owner signs per trade, bound to msg.sender and a nonce, and the owner can stop signing at any time, so migrating adds nothing for the trader beyond losing the service.
- Ruled out: a replay under EIP-8151: the dossier records none for this address.
- Ruled out: activity: not established by a check (the dossier lists no call in the 90 days to the block, a lead only); the card does not say whether trades still run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
