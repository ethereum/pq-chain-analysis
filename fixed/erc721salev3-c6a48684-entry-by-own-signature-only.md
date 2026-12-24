---
id: erc721salev3-c6a48684-entry-by-own-signature-only
format: 2
title: NFT sellers whose accounts take real code can no longer list on this sale
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6a4868416cb40142b237b9358fee73227bce150'
  name: ERC721SaleV3
  code: verified
  code_url: https://etherscan.io/address/0xc6a4868416cb40142b237b9358fee73227bce150#code
  copies: 1
  upgradeable: 'no'
  admin: '0xde7be13e080ff8d015d716f1cc61f3ff036c9a0b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers their signed listings stop counting once their accounts take real code, and offer them a listing
  path through ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0xc6a4868416cb40142b237b9358fee73227bce150'
  file: contracts/10_ERC721SaleV3/ERC721SaleV3.sol
  line: 1150
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the listing's signer is recovered with plain ECDSA, with no ERC-1271 path
  for:
  - action
  - what
- id: match
  source: '0xc6a4868416cb40142b237b9358fee73227bce150'
  file: contracts/10_ERC721SaleV3/ERC721SaleV3.sol
  lines:
  - 1876
  - 1877
  has: 'require(owner == ownerOf, "Buy:: owner should sign correct message");'
  says: buy requires the recovered signer to be the NFT's current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0xc6a4868416cb40142b237b9358fee73227bce150'
  file: contracts/10_ERC721SaleV3/ERC721SaleV3.sol
  line: 1878
  has: transferProxy.erc721safeTransferFrom(token, owner, msg.sender, tokenId);
  says: the NFT moves from the seller's wallet to the caller, so the buyer sends the call that checks the seller's
    signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: operator
  call: '0xec1d0a2674160be5d274326cb142bbd64d275226'
  fn: isOperator(address)(bool)
  args:
  - '0xc6a4868416cb40142b237b9358fee73227bce150'
  is: true
  says: the sale is an operator of its NFT transfer proxy at the block
  for:
  - evidence-2
- id: op-erc20
  call: '0x6a60e023066c922857498615b86483d4bac73277'
  fn: isOperator(address)(bool)
  args:
  - '0xc6a4868416cb40142b237b9358fee73227bce150'
  is: true
  says: the sale is an operator of its ERC-20 transfer proxy at the block
  for:
  - notes
- id: op-nonce
  call: '0x9d50ea098b6f29d0e6d8916d788862ea38c986b6'
  fn: isOperator(address)(bool)
  args:
  - '0xc6a4868416cb40142b237b9358fee73227bce150'
  is: true
  says: the sale can set nonces in its nonce holder at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6a48684, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC721SaleV3: buy and buyERC20 fill a listing only if the NFT''s current owner signed it with plain
    ECDSA (no ERC-1271), and the NFT goes to the caller, so the buyer sends the call; the sale is still an operator
    of its transfer proxies and nonce holder. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under
    the lead''s interim rule (15:00 UTC on #209): the seller loses and the buyer sends the checking call. Refuter
    agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. ERC721SaleV3: buy and buyERC20 fill a listing only if the NFT's current owner signed it with plain ECDSA (no ERC-1271), and the NFT goes to the caller, so the buyer sends the call; the sale is still an operator of its transfer proxies and nonce holder. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the seller loses and the buyer sends the checking call. Refuter agrees; no corrections."
  claims: "96df8dc1a4353786fee716474f8060f1e5d061e18f0c547450e78828eef6a1ae"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "9697485908e0cae8e2bc80aedf6526fe84bf8135dcab403168718e0c801a756a"

related: []
---

## What happens

This NFT sale fills a listing only if the NFT's current owner signed it with ECDSA, and the buyer sends that call. The buyer sends it and loses the purchase if the seller's signature fails, so it can call the seller's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0xc6a4868416cb40142b237b9358fee73227bce150#code) requires the signer of the listing to be the NFT's current owner, then sends the NFT to the caller.
- The sale is an operator of its [NFT transfer proxy](https://etherscan.io/address/0xEC1d0A2674160be5d274326Cb142BBd64d275226), so listings can still be filled.

## Reviewer notes

### Mechanism

buy (lines 1870-1882) reads the NFT's owner with ownerOf, builds the listing text with prepareMessage (token, tokenId, price, fee, nonce), recovers its signer with StringLibrary.recover (a personal_sign hash and a plain ecrecover, line 1150, all gas forwarded) and requires it to equal the owner (line 1877). It then moves the NFT from the owner to msg.sender through the TransferProxy (line 1878) and pays the owner. buyERC20 (lines 1884-1896) does the same and pulls the price from msg.sender. The buyer sends the call and loses by it (the purchase fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. cancel (lines 1862-1868) is the only call a seller makes here, and it only bumps the nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a seller with code: buy and buyERC20 have none (lines 1870-1896).
- Ruled out: a direct listing call: the contract has no function that lists or sells on the owner's direct call; cancel only bumps the nonce (lines 1862-1868).
- Ruled out: a path closed for good: at the block the sale is an operator of its NFT transfer proxy, its ERC-20 transfer proxy and its nonce holder.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas (line 1150).
- Ruled out: a signature re-checked later: the listing is checked in the same call that fills it.
- Ruled out: the owner-signed mint in the same source file belongs to MintableToken, a different contract; ERC721SaleV3 does not inherit it.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
