---
id: rcpro-340dba12-fixed-signer
format: 2
title: Ended token sale cannot sell again if its KYC signers' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit a KYC key's signature and cannot make that key vouch; only the constructor sets the
  keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  name: RCpro
  code: verified
  code_url: https://etherscan.io/address/0x340dba127f099dab9dc8599c75b16e44d9b02fdb#code
  copies: 1
  upgradeable: 'no'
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
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 155
  - 157
  has: if (!isKycSigner[signer]) {
  says: the signer recovered with ecrecover must be in isKycSigner, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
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
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 131
  - 135
  has: return buyer == msg.sender;
  says: a sender may buy only for itself
  for:
  - justification
  - what
- id: buytokens
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 144
  - 148
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens takes the KYC signature from its caller, who is the buyer
  for:
  - justification
  - what
- id: deliver
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 518
  - 523
  has: tokenSaleContract.claim(_buyer, pendingTokenUser[_buyer]);
  says: giveToken, reached from the signed path, delivers the tokens through the main sale
  for:
  - what
- id: gate
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 417
  - 420
  has: require(msg.sender == tokenSaleContract.owner() );
  says: the owner functions accept the main sale contract's owner
  for:
  - admin
  - evidence-3
  - what
- id: settime
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 422
  - 425
  has: if ( _newEnd != 0 ) endTime = _newEnd;
  says: setTime lets that owner write a new end time
  for:
  - evidence-3
  - what
- id: window
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 478
  - 482
  has: require( now < endTime );
  says: a purchase needs the current time to be before endTime
  for:
  - what
- id: buyer-ether
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  line: 512
  has: etherUser[_buyer] = etherUser[_buyer].add(msg.value.sub(refund));
  says: the ETH the contract takes is recorded as the buyer's until tokens are delivered
  for:
  - whose
- id: addrc
  source: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  file: RCpro.sol
  lines:
  - 651
  - 657
  has: rc[ msg.sender ]  = true;
  says: the main sale contract authorises a new sale contract that its owner deploys
  for:
  - action
- id: slot-sale
  storage: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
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
  - notes
- id: owner-nonce-before
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 324
  at: 24000000
  says: the owner had sent 324 transactions by block 24,000,000
  for:
  - notes
- id: owner-nonce
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 327
  says: 'the owner has sent 327 transactions by the block, three after block 24,000,000: its key is live'
  for:
  - what
- id: set-owner
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  data: '0xa0355eca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: setTime with a future end time succeeds from the owner
  for:
  - evidence-3
  - what
- id: set-other
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  data: '0xa0355eca000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: setTime reverts from another account
  for:
  - notes
- id: kyc1
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: 0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520 is a KYC signer
  for:
  - evidence-2
  - what
- id: kyc2
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: 0x4e315e5de2abbf7b745d9628ee60e4355c0fab86 is a KYC signer
  for:
  - evidence-2
  - what
- id: kyc-zero
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a KYC signer, so an empty recovery is refused
  for:
  - what
- id: signer1-code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: the first listed signer has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: the second listed signer has no code at the block
  for:
  - notes
- id: signer1-nonce
  nonce: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: 0
  says: the first listed signer has never sent a transaction
  for:
  - notes
- id: signer2-nonce
  nonce: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: 0
  says: the second listed signer has never sent a transaction
  for:
  - notes
- id: endtime
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  fn: endTime()(uint256)
  is: '1530309600'
  says: the end time is 29 June 2018
  for:
  - evidence-3
  - what
- id: ended
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  fn: ended()(bool)
  is: true
  says: the sale has ended at the block
  for:
  - evidence-3
  - what
- id: remaining
  call: '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  fn: remainingTokens()(uint256)
  is: '2398884345538181692270240'
  says: 'the sale is not sold out: about 2.40 million tokens of its cap remain'
  for:
  - what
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
  - '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  is: true
  says: the main sale contract still authorises this contract
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x340dba127f099dab9dc8599c75b16e44d9b02fdb'
  is: '0'
  says: this contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-340dba12, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An ended XRA sale that needs a signature of a KYC key set in the constructor. Buyers send the call
    and cannot make a key vouch: third-party, INFORMATIONAL, since a refused purchase reverts whole and ETH can
    be refunded. The main sale''s live owner can reopen it, so it is dormant, not closed. The refuter decoded the
    constructor input, which lists exactly two signers, and agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyImplementation needs isKycSigner of the ecrecover result, written only in the constructor; a simulated setTime from the main sale's owner reopens the ended sale"
  claims: "0c098033b3d704b46400378f1ce9961cb8dee7eafae5bb0d089da2935fef12fd"
related: []
---

## What happens

This MasterXriba sale sells to buyers who submit a signature of a KYC key set at deployment. It ended in June 2018; the main sale's owner can reopen it. If its KYC signers' accounts take real code, a reopened sale delivers no tokens: buyers cannot make the keys vouch.

## Evidence

- [buyImplementation](https://etherscan.io/address/0x340dba127f099dab9dc8599c75b16e44d9b02fdb#code) recovers the KYC signer with ECDSA and reverts unless it is a listed signer.
- The [constructor](https://etherscan.io/address/0x340dba127f099dab9dc8599c75b16e44d9b02fdb#code) writes the KYC signer list; two keys are listed at the block.
- The sale ended on 29 June 2018. The [owner](https://etherscan.io/address/0xa24c2da4ab12d8192db7a8277d23bad7360196d0) of the main sale contract can set a new end time with setTime.

## Reviewer notes

### Mechanism

buyTokens and buyTokensFor (RCpro.sol lines 137-148) call buyImplementation (lines 150-165), which hashes 'Eidoo icoengine authorization', address(0), the buyer, buyerId and maxAmount with sha256, recovers the signer with ecrecover and reverts unless isKycSigner holds it; releaseTokensTo (lines 431-435) then takes the ETH (takeEther) and giveToken delivers through TokenSale.claim. isKycSigner is written only in the KYCBase constructor (line 123); RCpro has no setter and no upgrade path. Two signers are listed at the block, 0xdd5e...0520 and 0x4e31...ab86, both without code and with nonce 0; either signature passes. Under EIP-8151 a signer with real code recovers to zero, which is not listed, so the call reverts. The buyer must be the caller (senderAllowedFor, lines 131-135), so the signer never sends the buyer's call and cannot vouch in it. Dormant, not closed: takeEther requires now < endTime (1530309600, 2018-06-29). setTime (lines 422-425) writes a new endTime for TokenSale.owner(), 0xa24c...96d0, an account without code whose nonce went from 324 at block 24,000,000 to 327 at the block; an eth_call of setTime from it succeeds and from another account reverts. remainingTokens is about 2.40 million, TokenSale holds about 105,022 XRA, and this contract is still an authorised RC there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signature-free purchase: the fallback (lines 466-474) takes ETH during a sale and records pending tokens, but giveToken, which delivers them, is reached only through the signed path; the owner's refundEther (lines 549-553) returns that ETH. The contract holds no ETH at the block, so no buyer ETH is locked here.
- Ruled out: an ERC-1271 path for a signer with code: buyImplementation looks only at the recovered address (lines 155-157).
- Ruled out: a signature relied on earlier and checked later: it is checked in the same call that takes the ETH and delivers the tokens.
- Ruled out: a fixed gas amount: the compiler's ecrecover call forwards the remaining gas, so nothing fails with nobody migrating.
- Ruled out: closed for good: no date is fixed in code and remainingTokens is not 0; the owner's key is live (three transactions after block 24,000,000) and setTime succeeds from it.
- Ruled out: the copy 0x5f4d465a294c5e8258beb6a4459f69f933f6f5b1 runs the same code (same code hash) with the same two KYC signers and the same main sale; it ended on 2018-06-06 and is its own row.
- Ruled out: the exact signer list: isKycSigner is a mapping and the deployment transaction was not read, so the card says two keys are listed at the block, not that they are the only ones.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
