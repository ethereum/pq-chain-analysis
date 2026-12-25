---
id: buythefloorexchange-20eb324a-entry-by-own-signature-only
format: 2
title: Buyers whose accounts take real code can no longer bid for NFTs here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  name: BuyTheFloorExchange
  code: verified
  code_url: https://etherscan.io/address/0x20eb324ab10fb83ebe90a3f5d863068faba10124#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57bf3c9d7e9ec12d02b63d645da1714e2eb1d989'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell buyers that once their account has real code their bids cannot be filled here; revoking the token approval
  stops old bids.
evidence_level: source
checks:
- id: recover
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  line: 557
  has: address recoveredSignatureSigner = recover(sigHash,buyerSignature);
  says: sellNFT recovers the signer of the bid
  for:
  - evidence-1
  - what
- id: match
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  line: 561
  has: require(to == recoveredSignatureSigner, 'Invalid signature');
  says: the recovered signer must be the buyer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  line: 448
  has: return ecrecover(hash, v, r, s);
  says: recover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: seller
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  line: 562
  has: require(from == msg.sender, 'Not NFT Owner');
  says: the seller named in the call sends the transaction
  for:
  - action
  - justification
  - what
- id: nft
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  line: 573
  has: ERC721(nftContractAddress).safeTransferFrom(from, to, tokenId);
  says: the NFT moves from the seller to the buyer
  for:
  - what
  - whose
  - justification

- id: pay
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  line: 577
  has: require( IERC20(currencyToken).transferFrom(to, from, currencyAmount.sub(feeAmount) ), 'unable to pay' );
  says: the buyer's tokens move from its own account to the seller
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: fee
  call: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  fn: _fee_pct()(uint256)
  is: '1'
  says: the owner's fee is 1 percent at the block
  for:
  - evidence-2
- id: cancel
  source: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  file: BuyTheFloorExchange.sol
  lines:
  - 592
  - 593
  has: require(msg.sender == recoveredSignatureSigner, 'Not bid owner');
  says: cancelBid needs the buyer's recovered signature and the buyer as sender
  for:
  - notes
- id: no-1271
  selector: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0x20eb324ab10fb83ebe90a3f5d863068faba10124'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20eb324a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BuyTheFloor exchange: sellNFT accepts a bid only if ecrecover returns the buyer it names (lines 448,
    557, 561), and only the seller sends sellNFT (line 562, check seller); no ERC-1271 path; the buyer''s tokens
    stay in its own account. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209): the buyer who loses is the signer and the seller sends the checking call, so it stays
    in findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the seller check, and
    ''or cancel'' dropped from the text, since the buyer sends cancelBid itself (line 593). Refuter agreed with
    the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. BuyTheFloor exchange: sellNFT accepts a bid only if ecrecover returns the buyer it names (lines 448, 557, 561), and only the seller sends sellNFT (line 562, check seller); no ERC-1271 path; the buyer's tokens stay in its own account. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the buyer who loses is the signer and the seller sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the seller check, and 'or cancel' dropped from the text, since the buyer sends cancelBid itself (line 593). Refuter agreed with the earlier text."
  claims: "444f63af247b05ade786ff51d42b8bfc0ac5ab3692c3c2b8e65f3b9da1dc7661"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the seller loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "4e8a19f52cb09826ff31444c91036ebf4bf7239547a6a807f94f1e0c4fabba8e"

related: []
---

## What happens

This exchange swaps an NFT for a buyer's tokens when the NFT's owner sends a bid the buyer signed with ECDSA. The seller sends that call and loses the sale if the buyer's signature fails, so it can call the buyer's wallet first. An EIP-7702 delegation still works.

## Evidence

- [sellNFT](https://etherscan.io/address/0x20eb324ab10fb83ebe90a3f5d863068faba10124#code) accepts a bid only if ecrecover returns the buyer named in it; the code has no ERC-1271 path.
- [sellNFT](https://etherscan.io/address/0x20eb324ab10fb83ebe90a3f5d863068faba10124#code) then pulls the buyer's tokens straight to the seller and the owner with transferFrom.

## Reviewer notes

### Mechanism

sellNFT (lines 552-585) hashes the bid as EIP-712 data with the buyer `to` as bidderAddress (line 555), recovers the signer with recover (line 557), which calls ecrecover (line 448), and requires it to equal `to` (line 561). The sender must be the NFT's owner `from` (line 562). It burns the bid hash, moves the NFT from seller to buyer with safeTransferFrom (line 573) and pulls the buyer's ERC-20 by transferFrom to the seller (line 577) and a fee to the owner (line 578); _fee_pct is 1 at the block. cancelBid (lines 588-600) recovers the same signature and requires both to and msg.sender to equal the recovered address (lines 592-593). Under EIP-8151 alone a buyer with real code recovers nothing, so it can neither have a bid filled nor cancel one; it stops old bids by revoking its token approval. The contract takes no custody: tokens and NFTs move between the parties' accounts, and its fallback refuses ETH (line 482). The seller sends the call and loses by it (the sale fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way for a buyer to bid: the only state-changing functions are sellNFT, cancelBid and the ownership pair, and both bid functions recover the buyer's signature (lines 557, 590); this is not a signed shortcut beside a direct call.
- Ruled out: an ERC-1271 path: the code has neither isValidSignature selector nor the magic value 1626ba7e.
- Ruled out: a signature another party relied on earlier and that is checked later (PQ-15): the seller submits the bid and the check runs in the same call that uses it.
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no DELEGATECALL; the owner (an account with an EIP-7702 delegation, nonce 27) can only hand over ownership and receives the fee.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: a fixed gas amount: recover calls ecrecover as a Solidity builtin with all gas (line 448).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
