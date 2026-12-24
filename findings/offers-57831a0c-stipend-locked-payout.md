---
id: offers-57831a0c-stipend-locked-payout
format: 2
title: 'CryptoKitties offers refund outbid bidders by a send another party triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'A new bid or anyone''s cleanup pushes the refund; a coded bidder''s refund goes to the operator''s lost-and-found.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93"
  name: "Offers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 29803
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a failed refund claimable by its bidder, not under lost-and-found; a bidder with costly receive code loses its refund.'
evidence_level: source
checks:
- id: push
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  line: 485
  has: 'bool success = _to.send(_amount);'
  says: 'every payout is a 2,300-gas send'
  for: [what, evidence-1, justification, action]
- id: lost
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  line: 489
  has: 'totalLostAndFoundBalance = totalLostAndFoundBalance + _amount;'
  says: 'a failed send is booked to the lost-and-found balance'
  for: [what, evidence-2, justification, action]
- id: create
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  line: 572
  has: 'function createOffer(uint256 _tokenId) external payable whenNotFrozen {'
  says: 'anyone may place a new offer'
  for: [what, evidence-1]
- id: prev-bidder
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  line: 616
  has: 'previousBidder = previousOffer.bidder;'
  says: 'the refund goes to the stored previous bidder'
  for: [what, evidence-1]
- id: refund-outbid
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  lines: [631, 635]
  has: '_tryPushFunds('
  says: 'the new offer''s transaction pushes the outbid bidder''s refund'
  for: [what, evidence-1, justification]
- id: expired
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  line: 752
  has: 'function batchRemoveExpired(uint256[] _tokenIds) external whenNotFrozen {'
  says: 'anyone may clear expired offers, which refunds their bidders the same way'
  for: [what, notes]
- id: lf-withdraw
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  lines: [108, 112]
  has: 'function withdrawTotalLostAndFoundBalance() external onlyLostAndFound {'
  says: 'only the lost-and-found account takes that balance, to itself'
  for: [what, evidence-2, justification]
- id: lf-set
  source: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  file: Offers.sol
  line: 94
  has: 'function setLostAndFound(address _newLostAndFound) external onlyCEO {'
  says: 'the CEO names the lost-and-found account'
  for: [evidence-2, notes]
- id: frozen
  call: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  fn: frozen()(bool)
  is: false
  says: 'the contract is not frozen, so the bidders'' own pull withdrawal is closed'
  for: [notes]
- id: lf
  call: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  fn: lostAndFoundAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no lost-and-found account is set at the block'
  for: [evidence-2, notes]
- id: lf-balance
  call: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  fn: totalLostAndFoundBalance()(uint256)
  is: 302625000000000000
  says: '0.302625 ETH of failed pushes is already held as lost-and-found'
  for: [notes]
- id: cfo
  call: '0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93'
  fn: totalCFOEarnings()(uint256)
  is: 18188664156626506025
  says: '18.188664156626506025 ETH is the operator''s fee earnings'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93']
  is: 19876439156626506025
  says: 'the contract holds 19.876439156626506025 ETH'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createOffer and batchRemoveExpired push an outbid bidder's refund by send and book a failure to lost-and-found; not frozen; 19.88 ETH held, whose mixed."
  claims: "10d7ad0f241c4a21e455b2a16a2d589c2f5c508bcb9329d5b71b6e48d7fd015a"
related: []
---

## What happens

Dapper's offers contract escrows ETH bids on CryptoKitties. A higher bid, or anyone clearing expired offers, refunds the earlier bidder by send. If the bidder's account has code that can't take the 2,300-gas stipend, the refund is booked to the operator's lost-and-found instead.

## Evidence

- [createOffer](https://etherscan.io/address/0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93#code) is open to anyone and refunds the stored previous bidder through a send in the new bidder's transaction.
- [A failed send](https://etherscan.io/address/0x57831a0c76ba6b4fdcbadd6cb48cb26e8fc15e93#code) is added to the lost-and-found balance, which only the CEO-named account can withdraw; none is named at the block.

## Reviewer notes

### Mechanism

_tryPushFunds (lines 482-494) pays with _to.send and, on failure, adds the amount to totalLostAndFoundBalance (line 489). createOffer (line 572) overwrites the token's offer with the new bidder and then pushes the previous bidder's refund (lines 616, 631-635); batchRemoveExpired (line 752) deletes expired offers and pushes their refunds (line 789); both are open to anyone while not frozen. The bidder's own cancelOffer pushes the same way but in its own transaction. withdrawTotalLostAndFoundBalance (lines 108-112) pays the whole lost-and-found balance to lostAndFoundAddress, which the CEO sets (line 94); nothing returns it to the bidder on chain. bidderWithdrawFunds, a pull, works only once frozen. At the block: not frozen, no lost-and-found account set, 0.302625 ETH already in lost-and-found, 18.188664 ETH of CFO earnings (the operator's) out of 19.876439 ETH held; about 1.385 ETH is in users' open offers.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: a refund the bidder can always pre-empt: being outbid refunds it at once in the outbidder's transaction.
- Not read: whether the contract is still used; the operator may return lost-and-found amounts off chain.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
