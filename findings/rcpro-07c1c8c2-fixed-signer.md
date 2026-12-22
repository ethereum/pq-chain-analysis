---
id: rcpro-07c1c8c2-fixed-signer
format: 2
title: XRA token sale refuses buyers once both KYC signers' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit KYC signatures; once both fixed signers' accounts have real code, buyers cannot make
  them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  name: RCpro
  code: verified
  code_url: https://etherscan.io/address/0x07c1c8c2bce6290daa554118b7d208041615ce54#code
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
action: If the sale is to reopen, deploy a new sale contract with new KYC keys before both signers' accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 155
  - 157
  has: if (!isKycSigner[signer]) {
  says: the recovered address must be in isKycSigner, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 121
  - 125
  has: isKycSigner[kycSigners[i]] = true;
  says: the KYC signers are written in the constructor, the one assignment of the mapping in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buytokens
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 144
  - 148
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens names its caller as the buyer
  for:
  - evidence-1
  - justification
  - what
- id: buyfor
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 137
  - 142
  has: require(senderAllowedFor(buyerAddress));
  says: buyTokensFor requires senderAllowedFor for its buyer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 131
  - 135
  has: return buyer == msg.sender;
  says: senderAllowedFor accepts the buyer itself as the caller; RCpro does not override it
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 431
  - 435
  has: giveToken(buyer);
  says: after the signature check the call takes any ETH sent and delivers the buyer's tokens
  for:
  - what
- id: give
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 518
  - 529
  has: tokenSaleContract.claim(_buyer, pendingTokenUser[_buyer]);
  says: giveToken delivers the buyer's pending tokens and forwards the buyer's ETH; it has no check of the sale
    dates
  for:
  - what
  - whose
- id: fallback
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 466
  - 474
  has: takeEther(msg.sender);
  says: a plain payment is recorded through takeEther and does not call giveToken
  for:
  - notes
- id: record
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 512
  - 513
  has: etherUser[_buyer] = etherUser[_buyer].add(msg.value.sub(refund));
  says: the contract records each buyer's ETH and pending tokens
  for:
  - whose
- id: window
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 479
  - 482
  has: require( now < endTime );
  says: a payment is accepted before endTime
  for:
  - what
- id: gate
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 417
  - 420
  has: require(msg.sender == tokenSaleContract.owner() );
  says: the admin functions ask for the owner of the token sale contract
  for:
  - action
  - admin
  - evidence-3
  - what
- id: settime
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 422
  - 425
  has: if ( _newEnd != 0 ) endTime = _newEnd;
  says: that owner can set a new end time
  for:
  - action
  - admin
  - evidence-3
  - what
- id: register
  source: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  file: RCpro.sol
  lines:
  - 651
  - 657
  has: rc[ msg.sender ]  = true;
  says: the token sale contract registers a further sale contract that its owner deploys
  for:
  - action
- id: signer1
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  fn: isKycSigner(address)(bool)
  args:
  - '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: true
  says: the first deployment signer is a KYC signer at the block
  for:
  - action
  - justification
  - what
- id: signer2
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  fn: isKycSigner(address)(bool)
  args:
  - '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: true
  says: the second deployment signer is a KYC signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer1-code
  code: '0xdd5ecefcaa0cb5d75f7b72dc9d2ce446d6d00520'
  is: empty
  says: the first signer has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x4e315e5de2abbf7b745d9628ee60e4355c0fab86'
  is: empty
  says: the second signer has no code at the block
  for:
  - notes
- id: zero
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  fn: isKycSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a KYC signer, so an empty recovery is refused
  for:
  - what
- id: deploy
  tx: '0x3d9ac9c7c021b0207d8ac0de47601e3796a42afdcbabf4b76450273a9bda34ee'
  ok: true
  says: the deployment transaction, whose constructor input lists two KYC signers
  for:
  - action
  - justification
  - what
- id: sale-slot
  storage: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  slot: '0x2'
  is: '0x000000000000000000000000c1cf194c1449713bf811a93f4e1a6211c1713e34'
  says: slot 2 holds the token sale contract
  for:
  - admin
  - what
- id: ts-owner
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: owner()(address)
  is: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  says: the token sale contract's owner
  for:
  - action
  - admin
  - evidence-3
  - what
- id: owner-code
  code: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: empty
  says: that owner is an account without code at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 327
  says: that owner has sent 327 transactions by the block
  for:
  - action
  - evidence-3
  - what
- id: set-owner
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0xa24c2da4ab12d8192db7a8277d23bad7360196d0'
  is: 0x
  says: the owner can call setTime with a later end time at the block
  for:
  - action
  - evidence-3
  - what
- id: set-other
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  data: '0xa0355eca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400'
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: another account calling setTime reverts
  for:
  - notes
- id: endtime
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  fn: endTime()(uint256)
  is: '1527026399'
  says: the sale's end time is 22 May 2018
  for:
  - evidence-3
  - what
- id: ended
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  fn: ended()(bool)
  is: true
  says: the sale has ended at the block
  for:
  - action
  - evidence-3
  - what
- id: remaining
  call: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  fn: remainingTokens()(uint256)
  is: '2158804806592740869271671'
  says: about 2.16 million tokens of the sale's cap are unsold
  for:
  - what
- id: rc
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: rc(address)(bool)
  args:
  - '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  is: true
  says: the token sale contract still authorises this contract to deliver tokens
  for:
  - what
- id: token
  call: '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  fn: tokenContract()(address)
  is: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  says: the token on sale
  for:
  - what
- id: symbol
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: symbol()(string)
  is: XRA
  says: the token's symbol is XRA
  for:
  - what
- id: stock
  call: '0x7025bab2ec90410de37f488d1298204cd4d6b29d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1cf194c1449713bf811a93f4e1a6211c1713e34'
  is: '105022276963762644145076'
  says: the token sale contract holds about 105,022 XRA
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - notes
- id: claim-tx
  tx: '0xd295e90ddfd1c3f93ce2398846af290134b568a09e28f29e5f7d22eda867bcca'
  to: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  ok: true
  says: a buyer's buyTokens call that succeeded
  for:
  - evidence-2
- id: claim-log
  logs: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  topic: '0x74e336db80b339721548db3209451cf01bd48e4a996e1bcea7f1a2abf8b06070'
  topics:
  - '0x0000000000000000000000004e315e5de2abbf7b745d9628ee60e4355c0fab86'
  to: 6035617
  min: 1
  from: 6035617
  says: that call, in a block of 26 July 2018, logs KycVerified with the second signer
  for:
  - evidence-2
- id: no1271
  bytecode: '0x07c1c8c2bce6290daa554118b7d208041615ce54'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151: an account with real code recovers to nothing unless its own code vouches; a delegated
    account still recovers'
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07c1c8c2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: RCpro token sale: two KYC keys fixed at deployment, buyers submit their signatures. PQ-17 INFORMATIONAL,
    liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the sale ended in May 2018 and the token
    sale''s owner can reopen it. One sentence corrected after the refuter''s reading of its sibling: a reopened
    sale still takes plain ETH, but delivers no tokens without the signature.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: RCpro token sale: two KYC keys fixed at deployment, buyers submit their signatures. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner's 2"
  claims: "75a200ac805a0813cd8309d781b4f5df766d6e7c96ddd25d2fce3dacde82305d"
related: []
---

## What happens

This XRA token sale releases tokens when a buyer submits a signature from one of two KYC keys fixed at deployment. It ended in May 2018, but the token sale's owner can reopen it. Once both keys' accounts have real code, no buyer can collect tokens: buyers cannot make those accounts vouch.

## Evidence

- [The contract](https://etherscan.io/address/0x07c1c8c2bce6290daa554118b7d208041615ce54#code) recovers the KYC signer from the buyer's call and reverts unless its constructor listed that address.
- [A buyer's call](https://etherscan.io/tx/0xd295e90ddfd1c3f93ce2398846af290134b568a09e28f29e5f7d22eda867bcca) on 26 July 2018 passed with the signature of the second KYC key.
- The sale's end time is 22 May 2018; the [token sale's owner](https://etherscan.io/address/0xa24c2da4ab12d8192db7a8277d23bad7360196d0) can set a later one.

## Reviewer notes

### Mechanism

buyTokens and buyTokensFor (RCpro.sol, lines 137-148) call buyImplementation (150-165). It hashes the buyer, buyerId and maxAmount, recovers the signer with ecrecover and reverts unless isKycSigner holds it. releaseTokensTo (431-435) then takes any ETH sent and giveToken (518-529) delivers the pending tokens. isKycSigner is assigned in the KYCBase constructor alone (121-125); the deployment input lists two signers, 0xdd5e...0520 and 0x4e31...ab86, so one that has not migrated keeps the path open. The buyer must be the caller, so a signer cannot send the call for a buyer, and the buyer cannot make a signer's account vouch: third-party. State at the block: dormant. endTime is 1527026399 (2018-05-22) and takeEther refuses payments after it. The owner of the token sale contract (slot 2) is an account without code that can call setTime; this contract is still authorised there. giveToken has no date check, so a buyer who paid by a plain transfer could still collect after the end, as in the cited July 2018 call. The contract holds no ETH at the block, so giveToken cannot forward a pending buyer's recorded ETH until ETH comes in again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer with code asked through ERC-1271: lines 153-157 ask nothing of the signer, and the selector is absent from the runtime code.
- Ruled out: a setter for the KYC signers: the source assigns the mapping at line 123 alone, and the contract is not a proxy.
- Ruled out: closed for good: the token sale's owner can call setTime (the call succeeds from that address and reverts from another), tokens are unsold and the token sale contract holds XRA.
- Ruled out: a direct path: the fallback (466-474) takes payment without a signature during the sale, but records pending tokens only; delivery by this contract goes through the signed call. The token sale's owner can also move its XRA with withdrawTokens (668-670), at the owner's choice.
- Ruled out: a fixed gas amount: the calls to the sha256 and ecrecover precompiles forward all remaining gas in the runtime code.
- Ruled out: a signature checked again later (a rated issue): the signature is checked in the call that delivers the tokens.
- Ruled out: the sibling sale contract 0x652925633dbe6d274a3cf3d762ee920e2170c041 runs other code (RC) for the same token sale and has its own card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
