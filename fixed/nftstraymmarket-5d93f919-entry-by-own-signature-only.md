---
id: nftstraymmarket-5d93f919-entry-by-own-signature-only
format: 2
title: Straym offers fail once the trader who signed them has real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the sender loses or earns the trade, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  name: NFTStraymMarket
  project: straym
  code: verified
  code_url: https://etherscan.io/address/0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73a2e0c7d406a815799db58b02a79c1544667c76'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders whose accounts will take real code to accept others' offers instead of signing their own.
evidence_level: source
checks:
- id: sell-sig
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: require(signer == sellOffer.seller , 'wrong sell offer signature');
  says: a sell offer's recovered address must equal the seller it names
  lines:
  - 100
  - 101
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-sig
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: require(signer == buyOffer.buyer , 'wrong buy offer signature');
  says: a buy offer's recovered address must equal the buyer it names
  lines:
  - 126
  - 127
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with plain ecrecover
  line: 152
  for:
  - justification
  - what
- id: empty-reverts
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  lines:
  - 153
  - 155
  for:
  - what
- id: sell-guard
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: checkSellSignature(sellOffer,offerToken)
  says: acceptSellOffer is public and runs the seller's signature check
  lines:
  - 370
  - 378
  for:
  - evidence-1
- id: sell-caller
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: address offerBuyer = _msgSender();
  says: in acceptSellOffer the caller is the buyer
  line: 381
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-guard
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: _verifyBuyOffer(buyOffer, offerToken, zeroGas);
  says: acceptBuyOffer runs the buyer's signature check
  line: 414
  for:
  - evidence-2
- id: buy-caller
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: address offerSeller = _msgSender();
  says: in acceptBuyOffer the caller is the seller
  line: 415
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match-owner
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: onlyOwner
  says: matchOffer can be sent by the contract's owner
  lines:
  - 253
  - 265
  for:
  - evidence-3
  - justification
  - what
- id: match-both
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: _verifySellOffer(sellOffer, offerToken);
  says: matchOffer verifies the sell offer and the buy offer
  lines:
  - 229
  - 230
  for:
  - evidence-3
  - justification

- id: eth-pay
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: payable(offerSeller).transfer(sellerReceiveAmount);
  says: acceptSellOffer pays the seller in ETH
  line: 335
  for:
  - what
- id: weth-pay
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: IERC20(WETH).transferFrom(offerBuyer, offerSeller, sellerReceiveAmount);
  says: buy offers and matches pay the seller in WETH from the buyer's wallet
  line: 308
  for:
  - what
  - whose
- id: nft
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: IERC1155(offerTokenAddress).safeTransferFrom(offerSeller, offerBuyer, offerTokenId, offerAmount, '');
  says: the NFT moves from the seller's wallet to the buyer
  line: 389
  for:
  - what
  - whose
- id: project-name
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: EIP712("Straym Marketplace", "1")
  says: the contract's signing domain names the Straym Marketplace
  line: 38
  for:
  - project
  - what
- id: parents
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: contract NFTStraymMarket is Ownable, EIP712 {
  says: the contract inherits only ownership and typed-data signing, no upgrade code
  line: 15
  for:
  - upgradeable
- id: impl-slot
  storage: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: live-gate
  call: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  data: '0x01678d0400000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: wrong sell offer signature
  says: at the block acceptSellOffer reaches the signature check for any caller and refuses a signature that recovers
    another address
  for:
  - evidence-1
- id: owner
  call: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  fn: owner()(address)
  args: []
  is: '0x73a2e0c7d406a815799db58b02a79c1544667c76'
  says: the owner at the block, who can send matchOffer
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x73a2e0c7d406a815799db58b02a79c1544667c76'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x73a2e0c7d406a815799db58b02a79c1544667c76'
  is: 220
  says: the owner has sent 220 transactions
  for:
  - notes
- id: sales
  storage: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  slot: '0x1'
  is: 90
  says: the sale counter, raised once per sale, stands at 90
  for:
  - notes
- id: sales-counter
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  has: _itemIds.increment();
  says: each sale raises the counter
  lines:
  - 355
  - 356
  for:
  - notes
- id: gas-refund
  source: '0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d'
  file: contracts/NFTStraymMarket.sol
  line: 250
  has: IERC20(WETH).transferFrom(offerBuyer, _msgSender(), gasCost);
  says: matchOffer refunds the sender's gas cost from the buyer's WETH
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d93f919, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTStraymMarket: a trade recovers the seller''s or buyer''s signed offer in a call the other trader
    or the owner sends. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The path is
    live, with 90 sales counted. Not PQ-19: a migrated trader can accept others'' offers, which is not placing its
    own. Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. NFTStraymMarket: a trade recovers the seller's or buyer's signed offer in a call the other trader or the owner sends. PQ-21 INFORMATIONAL, liveness, un"
  claims: "d0de450c5cbf9a0fdff60f4b83907fc3985c5754ef858be405dfeb39c4a5ec24"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other trader sends acceptSellOffer or acceptBuyOffer and loses the trade when the signature fails; the owner sends matchOffer and is paid for its gas in it. Each can call the signer's wallet first, and that wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the sender loses or earns the trade, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "3524e0d7d8dd04f2c80eec48c401a1b7a459a441e0449426407ca5e852788050"

related: []
---

## What happens

Straym's market trades NFTs for ETH or WETH on offers signed by a seller or buyer, checked with ECDSA. The other trader or the owner sends the trade and loses or earns it if the signature fails, so it can call the signer's wallet first.

## Evidence

- [acceptSellOffer](https://etherscan.io/address/0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d#code) requires the recovered address to equal the seller; the caller is the buyer.
- [acceptBuyOffer](https://etherscan.io/address/0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d#code) requires the recovered address to equal the buyer; the caller is the seller.
- [matchOffer](https://etherscan.io/address/0x5d93f9196a3db019cd2d019bcb5d8f65724fbb4d#code) checks both signatures and is sent by the contract's owner.

## Reviewer notes

### Mechanism

Offers are EIP-712 messages kept off chain; no function records one for its caller. checkSellSignature (lines 86-103) and checkBuySignature (lines 112-129) recover with OpenZeppelin ECDSA (plain ecrecover, all gas forwarded, no ERC-1271) and compare with the seller or buyer named in the offer. acceptSellOffer (370-404) takes the buyer as the caller, acceptBuyOffer (406-439) takes the seller as the caller, and matchOffer (253-265, onlyOwner) needs both signatures. NFTs and WETH stay in the traders' wallets and move by approval within the trade. Under EIP-8151 alone a signer with real code recovers nothing, so the trade reverts; an EIP-7702 delegation still recovers. The other trader or the owner sends the call and loses or earns the trade (checks sell-caller, buy-caller, gas-refund); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The path is live at the block: the three functions have no pause, window or cap, and the owner is an account without code that has sent 220 transactions. A trade also needs the NFT contract to answer royaltyInfo, and the traders' approvals and balances. The sale counter stands at 90; when the last sale took place was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: both modifiers (lines 100-101, 126-127) call ECDSA.recover, which uses ecrecover.
- Ruled out: a direct call that places an offer: none; a migrated trader keeps the other side of a trade, as caller of acceptSellOffer or acceptBuyOffer, which needs a counterparty's signed offer.
- Ruled out: a signer that sends the checking call itself: matchOffer is open to the owner, and the accept functions make the caller the other trader.
- Ruled out: a fixed gas amount to the precompile: ecrecover is called from Solidity with the remaining gas (ECDSA.sol line 152).
- Ruled out: an upgrade path: the implementation slot is empty and the source has none; the DELEGATECALL byte the tool saw lies in the metadata at the end of the code.
- Ruled out: a closed path: a call at the block reaches the signature check and is refused for the wrong signer.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
