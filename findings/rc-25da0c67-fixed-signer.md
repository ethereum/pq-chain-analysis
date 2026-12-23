---
id: rc-25da0c67-fixed-signer
format: 2
title: Reopened token sale cannot deliver once its KYC signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit a KYC key's signature and cannot make that key vouch; the constructor fixed both keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  name: RC
  code: verified
  code_url: https://etherscan.io/address/0x25da0c67a63ebd8df47835992b22df503a807b44#code
  copies: 1
  admin: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: If the KYC signers' accounts take real code, sell through a new sale contract with other signers instead
  of reopening this one.
evidence_level: source
checks:
- id: recover
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 155
  - 158
  has: if (!isKycSigner[signer]) {
  says: the signer recovered with ecrecover must be in isKycSigner, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 121
  - 125
  has: isKycSigner[kycSigners[i]] = true;
  says: the KYC signers are written in the constructor, the one assignment of isKycSigner in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 131
  - 135
  has: return buyer == msg.sender;
  says: a sender is allowed only for itself as buyer
  for:
  - justification
  - what
- id: buyfor
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 137
  - 142
  has: require(senderAllowedFor(buyerAddress));
  says: buyTokensFor requires the buyer to be the caller
  for:
  - justification
  - what
- id: buytokens
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 144
  - 148
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens takes the KYC signature from its caller, who is the buyer
  for:
  - justification
  - what
- id: gate
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 222
  - 225
  has: require(msg.sender == tokenSaleContract.owner() );
  says: the owner functions accept the main sale contract's owner
  for:
  - admin
  - evidence-3
  - what
- id: settime
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 227
  - 230
  has: if ( _newEnd != 0 ) endTime = _newEnd;
  says: setTime lets that owner write a new end time
  for:
  - evidence-3
  - what
- id: window
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 283
  - 287
  has: require( now < endTime );
  says: a purchase needs the current time to be before endTime
  for:
  - what
- id: buyer-ether
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  line: 308
  has: etherUser[_buyer] = etherUser[_buyer].add(msg.value.sub(refund));
  says: the ETH the contract takes is recorded as the buyer's until tokens are delivered
  for:
  - whose
- id: addrc
  source: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  file: RC.sol
  lines:
  - 651
  - 657
  has: rc[ msg.sender ]  = true;
  says: the main sale contract authorises a new sale contract that its owner deploys
  for:
  - action
- id: slot-sale
  storage: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  slot: '0x2'
  is: '0x000000000000000000000000c1cf194c1449713bf811a93f4e1a6211c1713e34'
  says: the main sale contract is 0xc1cf194c1449713bf811a93f4e1a6211c1713e34
  for:
  - admin
  - what
- id: ts-owner
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: owner()(address)
  is: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  says: the main sale contract's owner is 0xa24c2da4ab12d8192db7a8277d23bad7360196d0
  for:
  - admin
  - evidence-3
  - what
- id: owner-code
  code: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce-before
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 324
  at: 24000000
  says: the owner had sent 324 transactions by block 24,000,000 (December 2025)
  for:
  - notes
- id: owner-nonce
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 327
  says: 'the owner has sent 327 transactions by the block, three of them after block 24,000,000: its key is live'
  for:
  - what
- id: set-owner
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  data: '0xa0355eca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: setTime with a future end time succeeds from the owner
  for:
  - evidence-3
  - what
- id: set-other
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  data: '0xa0355eca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: setTime reverts from another account
  for:
  - notes
- id: ctor-tx
  tx: '0xece119a2786538d936c8a1caa73456b5de368f4980ffbe819a2319d17b6d7fa0'
  ok: true
  says: the deployment transaction, whose constructor arguments list two KYC signers
  for:
  - evidence-2
  - justification
  - what
- id: signer1
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: 0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520 is a KYC signer
  for:
  - evidence-2
  - what
- id: signer2
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: 0x4e315e5de2abbf7b745d9628ee60e4355c0fab86 is a KYC signer
  for:
  - evidence-2
  - what
- id: signer1-code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: the first KYC signer has no code
  for:
  - notes
- id: signer2-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: the second KYC signer has no code
  for:
  - notes
- id: zero
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a KYC signer, so an empty recovery is refused
  for:
  - what
- id: endtime
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: endTime()(uint256)
  is: '1529089200'
  says: the end time is 15 June 2018
  for:
  - evidence-3
  - what
- id: ended
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: ended()(bool)
  is: true
  says: the sale has ended at the block
  for:
  - evidence-3
  - what
- id: remaining
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: remainingTokens()(uint256)
  is: '19994800564769211013517951'
  says: 'the sale is not sold out: about 19.99 million tokens of its cap remain'
  for:
  - what
- id: sold
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: soldTokens()(uint256)
  is: '4290460302198082035921'
  says: about 4,290 tokens were delivered through this contract
  for:
  - notes
- id: token
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: tokenContract()(address)
  is: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  says: the token sold is 0x7025bab2ec90410de37f488d1298204cd4d6b29d
  for:
  - what
- id: token-name
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: name()(string)
  is: MasterXriba
  says: that token's name is MasterXriba
  for:
  - what
- id: stock
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  is: '105022276963762644145076'
  says: the main sale contract still holds about 105,022 tokens to sell
  for:
  - what
- id: rc
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: rc(address)(bool)
  args:
  - '0x25da0c67a63ebd8df47835992b22df503a807b44'
  is: true
  says: the main sale contract still authorises this contract
  for:
  - notes
- id: claim
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: claim(address,uint256)(bool)
  args:
  - '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  - '1000000000000000000'
  from: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  is: true
  says: a token delivery asked by this contract still succeeds
  for:
  - notes
- id: price
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: price()(uint256)
  is: '1669475416526229606982'
  says: the rate contract still answers, so a price can be computed
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25da0c67a63ebd8df47835992b22df503a807b44'
  is: '0'
  says: this contract holds no ETH at the block
  for:
  - notes
- id: bonus
  call: '0x25da0c67a63ebd8df47835992b22df503a807b44'
  fn: bonusThreshold(uint256)(uint256)
  args:
  - '0'
  is: '0'
  says: the bonus paid after the end is 0
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25da0c67, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''cannot sell again'' is false. A reopened sale still takes plain ETH with no signature
    and books the tokens; only delivery fails. Say for example ''Reopened token sale cannot deliver tokens if its
    KYC signers'' accounts take real code'', and say in What happens that a buyer who pays plain ETH then gets no
    tokens and depends on the owner for a refund (refundEther). (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: RC token sale, a sibling of rc-0246ca32: two KYC keys fixed at deployment, buyers submit their
    signatures. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the sale
    ended in June 2018 and the token sale''s owner can reopen it. Refuter disagreed on the title; corrected. The
    mechanism says that plain ETH is still taken without a signature and that only the owner can refund it.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: RC token sale, a sibling of rc-0246ca32: two KYC keys fixed at deployment, buyers submit their signatures. PQ-17 INFORMATIONAL, liveness, unfixed"
  claims: "0b67cdf1971df1b87bdbded6196826d82641e55eac0dc127eedc99668c4805a3"
related: []
---

## What happens

This MasterXriba token sale sells to buyers who submit a signature from one of two fixed KYC keys. It is dormant: it ended in June 2018, but the owner can reopen it. Once both keys' accounts have real code, a reopened sale delivers no tokens: buyers cannot make a key vouch.

## Evidence

- [buyImplementation](https://etherscan.io/address/0x25da0c67a63ebd8df47835992b22df503a807b44#code) recovers the KYC signer with ECDSA and reverts unless it is a listed signer.
- The [deployment](https://etherscan.io/tx/0xece119a2786538d936c8a1caa73456b5de368f4980ffbe819a2319d17b6d7fa0) set two KYC signers; the constructor is the code that writes the list.
- The sale ended on 15 June 2018. The [owner](https://etherscan.io/address/0xa24c2da4ab12d8192db7a8277d23bad7360196d0) of the main sale contract can set a new end time with setTime.

## Reviewer notes

### Mechanism

buyTokens and buyTokensFor call buyImplementation (lines 150-165). It hashes the text 'Eidoo icoengine authorization', the zero address, the buyer, buyerId and maxAmount, recovers the signer and reverts unless isKycSigner holds it; releaseTokensTo then takes the ETH and giveToken delivers through TokenSale.claim. isKycSigner is written in the constructor (line 123) and nowhere else; RC has no setter for it and no upgrade path. The deployment passed two signers, 0xdd5e...0520 and 0x4e31...ab86; either one's signature passes, so purchases stop only when neither can sign. Both have no code and nonce 0. The buyer must be the caller, so the signer cannot send a buyer's call. Dormant, not closed: takeEther requires now < endTime (1529089200, 2018-06-15). RC.setTime writes a new endTime for TokenSale.owner(), 0xa24c...96d0, an account without code whose nonce went from 324 at block 24,000,000 to 327 at the block. The other guards would pass: remainingTokens is about 19.99 million, TokenSale holds about 105,022 XRA, RC is still authorised there, claim still transfers, and the rate contract answers. During a sale the fallback still takes plain ETH without a signature, but delivers tokens only through the signed path; until then only the owner can refund that ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: no cap is reached and no date is fixed in the code. setTime succeeds from the token sale's owner and reverts from another account, and that owner sent transactions in 2026.
- Ruled out: a signature-free purchase: the fallback (lines 271-279) takes ETH during the sale and records pending tokens, but giveToken, which delivers them, is reached through the signed path. After the end the fallback pays only a bonus, and the one bonus set is 0.
- Ruled out: a locked buyer: a buyer who paid through the fallback needs the signed path to receive tokens, also after the end, or the owner's refundEther (lines 345-349). The contract holds no ETH at the block, so no buyer ETH is locked here.
- Ruled out: an ERC-1271 path: buyImplementation looks only at the recovered address (lines 155-157).
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the runtime code passes all remaining gas to the calls that could be the recovery.
- Ruled out: the second contract in the same source file, RCpro: this address runs RC.
- Ruled out: the sibling sale contracts of the same token sale, 0x0246ca32..., 0x07c1c8c2... and 0x65292563..., have cards of their own.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
