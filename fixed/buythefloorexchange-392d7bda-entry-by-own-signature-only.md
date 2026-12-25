---
id: buythefloorexchange-392d7bda-entry-by-own-signature-only
format: 2
title: Buy The Floor bidders whose accounts take real code can no longer bid
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a buyer with real code; the seller sends and loses the sale, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  name: BuyTheFloorExchange
  code: verified
  code_url: https://etherscan.io/address/0x392d7bda765d8bbe626abeb2127e6d6395eff44c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57bf3c9d7e9ec12d02b63d645da1714e2eb1d989'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell bidders that an account with real code can no longer place bids here; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: sell-fn
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  line: 560
  has: function sellNFT(address nftContractAddress, uint256 tokenId, address from, address to,
  says: sellNFT is public and takes the seller, the buyer and the buyer's signature as arguments
  for:
  - evidence-1
  - evidence-2
  - what
- id: sig
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  line: 565
  has: address recoveredSignatureSigner = recover(sigHash,buyerSignature);
  says: the buyer's bid signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  line: 452
  has: return ecrecover(hash, v, r, s);
  says: recover uses the ecrecover builtin
  for:
  - notes
- id: match
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  line: 569
  has: require(to == recoveredSignatureSigner, 'Invalid signature');
  says: the recovered address must equal the buyer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  line: 570
  has: require(from == msg.sender, 'Not NFT Owner');
  says: only the seller named in the call can submit the fill
  for:
  - evidence-1
  - what
- id: pay
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  lines:
  - 583
  - 598
  has: ERC721(nftContractAddress).safeTransferFrom(from, to, tokenId);
  says: the NFT moves from seller to buyer and the buyer's tokens are pulled to seller and owner in the same call
  for:
  - justification
- id: cancel-sender
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  line: 609
  has: require(msg.sender == recoveredSignatureSigner, 'Not bid owner');
  says: cancelBid also needs the buyer's signature, sent by the buyer itself
  for:
  - evidence-2
- id: gas-all
  bytecode: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  has: 5afa
  says: the recovery's STATICCALL takes all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: no-1271
  bytecode: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: fee
  call: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  fn: _fee_pct()(uint256)
  is: '1'
  says: the fee is 1% at the block
  for:
  - notes
- id: chain
  call: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  fn: _chain_id()(uint256)
  is: '1'
  says: the bid domain uses chain id 1, so mainnet bids can verify
  for:
  - notes
- id: owner
  call: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  fn: owner()(address)
  is: '0x57bf3c9d7e9ec12d02b63d645da1714e2eb1d989'
  says: the owner, who receives the fee
  for:
  - notes
- id: no-eth
  source: '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  file: BuyTheFloorExchange.sol
  lines:
  - 485
  - 486
  has: revert();
  says: the fallback rejects ETH
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x392d7bda765d8bbe626abeb2127e6d6395eff44c'
  is: '0'
  says: the contract holds 0 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code and still recovers one with an EIP-7702 delegation
  for:
  - action
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-392d7bda, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BuyTheFloor: sellNFT is sent by the NFT''s owner (line 570) and needs the buyer''s EIP-712 bid (chain
    id, expiry block) to recover to the buyer; no ERC-1271, no upgrade, fee 1%. PQ-21, INFORMATIONAL, liveness.
    Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses,
    and another party sends the checking call, which the card''s check names; until the owner rules, such rows do
    not move to fixed/. Corrected by the reader after the refuter: unfixed added and What happens rewritten to say
    who sends. Reviewer notes rewritten before filing so that none says the vouch covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sellNFT requires recover(sigHash)==to (line 565) and from==msg.sender; no 1271, no upgrade; checks ok; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "c66600c9acc7140fc7c13164a74379899df1c58b90529445fae50cbed594f375"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends the call and loses the sale when the buyer's signature fails, so it calls the buyer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The seller sends the call and loses the sale if the buyer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "9a3580e248065c50ea49e53e98a047073b0595ea7709ccbe3e90ddbc6eb11039"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seller shows only the named seller submits the fill and loses the sale when the buyer's bid signature fails, so it calls that wallet first: covered"
  claims: "9a3580e248065c50ea49e53e98a047073b0595ea7709ccbe3e90ddbc6eb11039"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seller shows only the named seller submits the fill and loses the sale when the buyer's bid signature fails, so it calls that wallet first: covered"
  claims: "97e32d469476e91399eac5031a1206d481407a52492d5fa52f9b393848b853b8"
related: []
---

## What happens

BuyTheFloorExchange lets an NFT's owner fill a buyer's signed bid, which must recover by ECDSA to that buyer. The owner sends the call and loses the sale if that fails, so it can call the buyer's wallet first, which vouches.

## Evidence

- [sellNFT](https://etherscan.io/address/0x392d7bda765d8bbe626abeb2127e6d6395eff44c#code) requires the recovered signer to equal the buyer `to`, and the caller to be the seller.
- The [contract](https://etherscan.io/address/0x392d7bda765d8bbe626abeb2127e6d6395eff44c#code) has no ERC-1271 path and no function that buys without the buyer's signature.

## Reviewer notes

### Mechanism

sellNFT (lines 560-592) is external and requires from == msg.sender, so only the NFT's seller submits it. It hashes the bid (EIP-712, BidPacket with the buyer `to` as bidderAddress, line 563), recovers it with ECRecovery.recover (lines 426-454, the Solidity ecrecover builtin, which forwards all remaining gas to the precompile: GAS STATICCALL in the bytecode) and requires the result to equal `to` (line 569). It then burns the hash, checks expiry and an optional project id, moves the NFT from the seller to the buyer with safeTransferFrom (line 583) and pulls the buyer's approved ERC-20 to the seller and the fee to the owner with transferFrom (lines 597-598). Funds and NFTs move between the parties; the contract rejects ETH (lines 485-487). cancelBid (604-616) also needs the buyer's signature and the buyer as caller, but it only burns a bid, so a migrated buyer loses nothing by it. There is no function that places a bid or buys without the buyer's signature, and no ERC-1271 check. Owned has only transferOwnership and acceptOwnership; fee and chain id are set in the constructor and have no setter. The seller sends the call and loses the sale when the buyer's signature fails, so it can call the buyer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a buyer with real code: the recovered address is compared with `to` directly (line 569); the selectors 1626ba7e and 20c13b0b are absent from the code.
- Ruled out: a direct way to buy (a signed shortcut beside a direct call): the contract's state-changing functions are sellNFT, cancelBid, transferOwnership and acceptOwnership; none buys without the buyer's signature.
- Ruled out: a signature checked again after others relied on it: the bid is checked in the same call that moves the NFT and the payment; the seller has delivered nothing before the check.
- Ruled out: a fixed gas amount for the precompile: the recovery is a STATICCALL with all remaining gas (GAS opcode just before STATICCALL), not a constant.
- Ruled out: a closed path: the contract has no pause or switch, cannot be upgraded, and its fee is 1% at the block; whether anyone still fills bids is not read (no log scan).
- Ruled out: funds the contract holds: it rejects ETH and holds 0 ETH at the block; tokens and NFTs move between buyer, seller and owner in the same call.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
