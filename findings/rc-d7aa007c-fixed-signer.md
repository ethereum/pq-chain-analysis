---
id: rc-d7aa007c-fixed-signer
format: 2
title: Reopened token sale cannot sell once both its KYC signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit a KYC key's signature and cannot make that key vouch; the constructor fixed both keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  name: RC
  code: verified
  code_url: https://etherscan.io/address/0xd7aa007c3e7ab454ffe3e20f0b28f926db295477#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before both KYC signers' accounts take real code, move any further sale to a new sale contract with other
  signers.
evidence_level: source
checks:
- id: recover
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 155
  - 158
  has: if (!isKycSigner[signer]) {
  says: the recovered signer must be a listed KYC signer, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 121
  - 125
  has: isKycSigner[kycSigners[i]] = true;
  says: the constructor writes the signers, the one write in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyfor
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 137
  - 142
  has: require(senderAllowedFor(buyerAddress));
  says: buyTokensFor needs the buyer to be the caller
  for:
  - justification
  - what
- id: sender
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 131
  - 135
  has: return buyer == msg.sender;
  says: a sender is allowed only for itself
  for:
  - notes
- id: buy
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 144
  - 148
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens takes the signature from its caller, the buyer
  for:
  - justification
  - what
- id: window
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 229
  - 233
  has: require( now < endTime );
  says: a purchase must come before endTime
  for:
  - notes
- id: settime
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 217
  - 225
  has: if ( _newEnd != 0 ) endTime = _newEnd;
  says: the main sale's owner sets a new end time
  for:
  - admin
  - what
- id: forward
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 370
  - 375
  has: wallet.transfer(walletAmount);
  says: the buyers' ETH goes on to the operator's wallets in the same call
  for:
  - whose
- id: addrc
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 379
  - 385
  has: rc[ msg.sender ]  = true;
  says: the main sale can list a new sale contract
  for:
  - action
- id: buyable
  source: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  file: RC.sol
  lines:
  - 324
  - 332
  has: require( now < endTime ); // check if ended
  says: the main sale must also be open
  for:
  - notes
- id: slot
  storage: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  slot: '0x2'
  is: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  says: the main sale contract this one uses
  for:
  - admin
- id: ts-owner
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: owner()(address)
  is: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  says: the main sale's owner
  for:
  - admin
  - what
- id: listed
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: rc(address)(bool)
  args:
  - '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  is: true
  says: the main sale still lists this contract
  for:
  - notes
- id: ts-end
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: endTime()(uint256)
  is: 1530309600
  says: the main sale ended on 29 June 2018
  for:
  - notes
- id: end
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: endTime()(uint256)
  is: 1522425600
  says: this sale ended on 30 March 2018
  for:
  - what
- id: ended
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: ended()(bool)
  is: true
  says: the sale is over
  for:
  - what
- id: sold
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: soldTokens()(uint256)
  is: 208583807548018317079566
  says: 208,583 tokens were sold here
  for:
  - evidence-3
  - what
- id: left
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: remainingTokens()(uint256)
  is: 5791416192451981682920434
  says: about 5.79 million are left on its count
  for:
  - notes
- id: tname
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: name()(string)
  is: MasterXriba
  says: the token is MasterXriba
  for:
  - what
- id: tok
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: tokenContract()(address)
  is: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  says: the token the main sale sells
  for:
  - notes
- id: c1
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: the owner's call that extends this sale succeeds
  for:
  - what
- id: c2
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: the owner's call that extends the main sale succeeds
  for:
  - what
- id: k1
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: 0xdd5ecefc is a KYC signer
  for:
  - what
- id: k2
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: 0x4e315e5d is a KYC signer
  for:
  - what
- id: zero
  call: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, which an empty recovery gives, is not a signer
  for:
  - what
- id: k1code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: the first KYC signer has no code
  for:
  - notes
- id: k2code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: the second KYC signer has no code
  for:
  - notes
- id: ocode
  code: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: nonce
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 327
  says: the owner has sent 327 transactions
  for:
  - notes
- id: used
  tx: '0xe2a395b7b13e1e5bd3abe5089c2d6e89b04809eaef5db6f0222a176ff5ccb036'
  to: '0xd7aa007c3e7ab454ffe3e20f0b28f926db295477'
  ok: true
  says: a purchase of March 2018 went through
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - action
  - justification
  - what
- id: ctx
  tx: '0xe5d86dff2c4139854f8748f17073af422c03455461c6f237da53ee2688fe341b'
  ok: true
  says: the transaction that created this contract; its constructor input lists exactly two signers
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7aa007c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it only says what to do once both KYC signers have taken real code; it must say what
    to do before. Say: ''Before both KYC signers'' accounts take real code, move any further sale to a new sale
    contract with other signers.'' All other parts hold. (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on the action (say what to do before); corrected, and the creation transaction
    added for the two keys'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on the action (say what to do before); corrected, and the creation transaction added for the two keys"
  claims: "43ab42ba5fb5e7d204f89ed79c8f211c93e7c6ba3f09d25305c6ef0bfbea43d4"
related: []
---

## What happens

This contract sold MasterXriba tokens to buyers who submit a signature of one of two fixed KYC keys. It is dormant: the sale ended in March 2018, but its owner can reopen it. Once both keys' accounts have real code, a reopened sale refuses every buyer: buyers cannot make the keys vouch.

## Evidence

- [buyImplementation](https://etherscan.io/address/0xd7aa007c3e7ab454ffe3e20f0b28f926db295477#code) recovers the KYC signer and reverts unless it is one of the listed signers.
- [The constructor](https://etherscan.io/address/0xd7aa007c3e7ab454ffe3e20f0b28f926db295477#code) is the one place that writes the list of signers.
- [A purchase](https://etherscan.io/tx/0xe2a395b7b13e1e5bd3abe5089c2d6e89b04809eaef5db6f0222a176ff5ccb036) went through in March 2018; 208,583 tokens were sold in all.

## Reviewer notes

### Mechanism

buyTokens and buyTokensFor (RC.sol lines 137-148) call buyImplementation (150-165). It hashes a fixed text, this address, the buyer, buyerId and maxAmount, recovers the signer and reverts unless isKycSigner holds it; releaseTokensTo (229-243) then passes the ETH to TokenSale.buyFromRC, which sends the tokens to the buyer in the same call. isKycSigner is written in the constructor (123) and nowhere else. Either signer's signature passes, so sales stop only when neither can sign. The buyer must be the caller, so a signer cannot send a buyer's call: third-party.

State: dormant. This contract's endTime is 30 March 2018 and the main sale's is 29 June 2018. Both have a setTime for the same owner, 0xa24c2da4, an account without code whose nonce went from 324 at block 24,000,000 to 327 at the block; both calls succeed from it. About 5.79 million tokens are left on this contract's count and the main sale still lists it.

After the end the fallback (274-289) pays a bonus without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: closed for good: no cap is reached and no date is fixed in the code.
- Ruled out: a setter or upgrade for the keys: isKycSigner has one write, in the constructor; not a proxy.
- Ruled out: a locked buyer: tokens are delivered in the purchase call, and the later bonus needs no signature.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: the main sale contract in the same source file: this address runs RC.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
