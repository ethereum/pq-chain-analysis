---
id: rc-35159cd9-fixed-signer
format: 2
title: Ended token sale cannot deliver again if both its KYC signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers send the KYC signature and cannot make the key vouch; no function replaces the two keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  name: RC
  code: verified
  code_url: https://etherscan.io/address/0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Sign with the key whose account has no real code; once both have it, sell through a new contract with new
  KYC signers.
evidence_level: source
checks:
- id: recover
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  line: 155
  has: address signer = ecrecover(hash, v, r, s);
  says: buyImplementation recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  lines:
  - 156
  - 157
  has: if (!isKycSigner[signer]) {
  says: a recovered address that is not a KYC signer reverts the purchase
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  lines:
  - 121
  - 125
  has: isKycSigner[kycSigners[i]] = true;
  says: the KYC signers are written only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: release
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  line: 163
  has: return releaseTokensTo(buyerAddress);
  says: a passing signature releases the tokens to the buyer
  for:
  - what
- id: give
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  lines:
  - 236
  - 240
  has: giveToken(buyer);
  says: releaseTokensTo calls giveToken, which claims the buyer's pending tokens
  for:
  - what
- id: buyer-sends
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  line: 147
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: the buyer sends the purchase with the KYC signature
  for:
  - justification
  - what
- id: etheruser
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  line: 308
  has: etherUser[_buyer] = etherUser[_buyer].add(msg.value.sub(refund));
  says: ETH the contract holds is recorded per buyer
  for:
  - whose
- id: settime
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  lines:
  - 227
  - 230
  has: function setTime(uint256 _newStart, uint256 _newEnd) public onlyTokenSaleOwner {
  says: the token sale's owner can set new start and end times
  for:
  - action
  - evidence-3
  - what
- id: endtime
  call: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  fn: endTime()(uint256)
  is: '1526335200'
  says: the sale ended at 2018-05-14 22:00 UTC
  for:
  - evidence-3
  - what
- id: sale-owner
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: owner()(address)
  is: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  says: the TokenSale this contract uses is owned by 0xa24c…96d0
  for:
  - action
  - what
- id: sale-owner-code
  code: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: empty
  says: the TokenSale owner is an account without code
  for:
  - action
  - what
- id: sale-owner-nonce
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  min: 327
  says: the TokenSale owner has sent transactions
  for:
  - notes
- id: deploy
  tx: '0xac2c014789a76693705b13b61ff2c8d59df8cd5f4e473390891c36dae8c5622f'
  ok: true
  says: the deployment of this contract, whose arguments name the two KYC signers
  for:
  - evidence-2
- id: signer1
  call: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: 'true'
  says: 0xdd5e…0520 is a KYC signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer2
  call: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: 'true'
  says: 0x4e31…fab86 is a KYC signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer1-code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: the first KYC signer's account has no code
  for:
  - evidence-2
- id: signer2-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: the second KYC signer's account has no code
  for:
  - evidence-2
- id: zero-signer
  call: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: an empty recovery is not a KYC signer
  for:
  - notes
- id: no-1271
  bytecode: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: refund
  source: '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  file: RC.sol
  lines:
  - 345
  - 349
  has: to.transfer(etherUser[to]);
  says: the TokenSale owner can refund a buyer's recorded ETH
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  is: '0'
  says: this address holds no ETH
  for:
  - notes
- id: xra
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  is: '0'
  says: this address holds no XRA
  for:
  - notes
- id: rc-listed
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: rc(address)(bool)
  args:
  - '0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78'
  is: 'true'
  says: the TokenSale still accepts this contract as a seller
  for:
  - notes
- id: sale-stock
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  is: '105022276963762644145076'
  says: the TokenSale still holds XRA to deliver
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35159cd9, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: any of the two KYC keys passes (isKycSigner), so one key taking real code stops only
    that key''s signatures; purchases stop only when both keys'' accounts take real code; action: a new deployment
    is needed only once both KYC keys'' accounts take real code; while one key has no code, the sale can sign with
    it (the card was edited after this answer)'
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An ended token sale that delivers tokens only on a signature of one of two KYC keys set in the constructor.
    The buyer sends the call and cannot make a key vouch, and nothing replaces the keys: third-party, INFORMATIONAL,
    since no funds are held here and ETH can be refunded. The main sale''s owner can reopen it, so it is dormant,
    not closed. The refuter objected that one key moving stops nothing; right, so the text now says purchases stop
    only when both keys have real code, and the action names the other key first.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyImplementation needs isKycSigner of the ecrecover result, written only in the constructor; the sale ended in 2018 and setTime lets the sale's live owner reopen it"
  claims: "00dd797d49eeb90de8070b1f830863969fcd22b4403871f9e5fce3ae1c673363"
related: []
---

## What happens

This sale delivers tokens to a buyer only with a signature from one of two KYC keys fixed at deployment. Its sale ended in May 2018; the sale's owner can reopen it. If both keys' accounts take real code, purchases stop; buyers cannot make a key vouch. One key without code is enough.

## Evidence

- [buyImplementation](https://etherscan.io/address/0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78#code) recovers the signer with ecrecover and reverts unless it is a KYC signer set in the constructor.
- The [deployment](https://etherscan.io/tx/0xac2c014789a76693705b13b61ff2c8d59df8cd5f4e473390891c36dae8c5622f) set two KYC signers, both accounts without code at the block.
- The sale's [end time](https://etherscan.io/address/0x35159cd955e22cffd8fe45b8bbced5b4ebe0ea78#readContract) is 14 May 2018; setTime lets the token sale's owner move it.

## Reviewer notes

### Mechanism

buyTokens and buyTokensFor (RC.sol, lines 137-148) call buyImplementation, which hashes the buyer's id and cap, recovers the signer with ecrecover (line 155) and reverts unless isKycSigner[signer] is true (line 156). On success it calls releaseTokensTo (line 163), which forwards any ETH and calls giveToken (lines 236-240), the only caller of tokenSaleContract.claim for a buyer's pending tokens (line 319). isKycSigner is written only in the KYCBase constructor (line 123); the deployment set 0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520 and 0x4e315e5de2abbf7b745d9628ee60e4355c0fab86, both without code and with nonce 0 at the block. Under EIP-8151 a key whose account takes real code recovers nothing, so its signatures are refused. Under the amended text the buyer sends the transaction, and cannot make the KYC key vouch; no direct call replaces the key: unfixed third-party. The sale ended at 1526335200 (2018-05-14); setTime (line 227) lets the TokenSale owner, an account without code that has sent 327 transactions, move the times, so the sale is dormant, not closed for good. The same owner can refund a buyer's ETH (refundEther, line 345), so a buyer who paid through the fallback is not locked out of its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and buyImplementation has no other branch.
- Ruled out: an empty recovery passing: isKycSigner(address(0)) is false at the block.
- Ruled out: a closed path: the sale ended in 2018, but setTime by the live TokenSale owner can reopen it; the TokenSale still holds about 105,022 XRA and still lists this contract as a seller (rc is true).
- Ruled out: funds locked for good: this address holds no ETH and no XRA at the block, and refundEther lets the TokenSale owner return a buyer's recorded ETH.
- Ruled out: a direct path: the fallback takes ETH without a signature, but only buyImplementation delivers the pending tokens through giveToken.
- Ruled out: 0x4874fd71cd01e83cfaf8bdc0bbff452c655bd3d0 runs the same code (same code hash); it is another address with its own state and is not described here.
- Ruled out: one signer moving alone: either key's signature passes, so the other key can still sign purchases.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
