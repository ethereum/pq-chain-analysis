---
id: blockchaincasino-6eb0e558-stipend-locked-payout
format: 2
title: 'BlockChainCasino pays bettors only by sends that others trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'A failed payout to a coded bettor is only logged and the ETH stays with the house; the owner needn''t pay it by hand.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6eb0e558140025cb740f99979613a0876685f0be"
  name: "BlockChainCasino"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6eb0e558140025cb740f99979613a0876685f0be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd4be0897bab5f17439aff5ca4c5c4b2b499532bc"
value:
  usd: 2905
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can repay a bettor by hand with withdrawFunds.'
evidence_level: source
checks:
- id: store
  source: '0x6eb0e558140025cb740f99979613a0876685f0be'
  file: BlockChainCasino.sol
  line: 285
  has: 'bet.gambler = msg.sender;'
  says: 'the bettor is stored when it bets'
  for: [what, evidence-1, whose]
- id: settle
  source: '0x6eb0e558140025cb740f99979613a0876685f0be'
  file: BlockChainCasino.sol
  line: 327
  has: 'function settleBet(uint reveal, bytes32 blockHash) external {'
  says: 'anyone who knows the reveal can settle'
  for: [what, evidence-1, justification]
- id: send
  source: '0x6eb0e558140025cb740f99979613a0876685f0be'
  file: BlockChainCasino.sol
  line: 452
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send; a failure is only logged'
  for: [what, evidence-1, justification, action]
- id: owner-path
  source: '0x6eb0e558140025cb740f99979613a0876685f0be'
  file: BlockChainCasino.sol
  line: 253
  has: 'function withdrawFunds(address beneficiary, uint withdrawAmount) external onlyOwner {'
  says: 'the owner can send free funds to any address'
  for: [evidence-2, notes]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73eaddae7b875ad09f44893942376061f7a1c3036e31611fe0527fe1fdb4b41ae39175c6cd036073366754ca7ab5a5a9e30e70b64729d9047f5c63610000527f00923f6000000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f0000000000000000000000000000000000000000000000000000000000000000736eb0e558140025cb740f99979613a0876685f0be5af161200052611fe05173eaddae7b875ad09f44893942376061f7a1c3036e3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'a third party''s refundBet pays the stored bettor its 0.1 ETH stake'
  for: [evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73eaddae7b875ad09f44893942376061f7a1c3036e31611fe0527fe1fdb4b41ae39175c6cd036073366754ca7ab5a5a9e30e70b64729d9047f5c63610000527f00923f6000000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f0000000000000000000000000000000000000000000000000000000000000000736eb0e558140025cb740f99979613a0876685f0be5af161200052611fe05173eaddae7b875ad09f44893942376061f7a1c3036e3103612020526040612000f3'
    '0xeaddae7b875ad09f44893942376061f7a1c3036e':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-2, justification, what, action]
- id: owner
  call: '0x6eb0e558140025cb740f99979613a0876685f0be'
  fn: owner()(address)
  is: '0xd4be0897bab5f17439aff5ca4c5c4b2b499532bc'
  says: 'the owner is 0xd4be0897'
  for: [evidence-2, notes]
- id: locked
  call: '0x6eb0e558140025cb740f99979613a0876685f0be'
  fn: lockedInBets()(uint128)
  is: 191100000000000000
  says: '0.1911 ETH is set aside for open bets'
  for: [whose, notes]
- id: bettor-code
  code: '0xeaddae7b875ad09f44893942376061f7a1c3036e'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: owner-code
  code: '0xd4be0897bab5f17439aff5ca4c5c4b2b499532bc'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6eb0e558140025cb740f99979613a0876685f0be']
  is: 1937199999999999985
  says: 'the contract holds 1.9372 ETH'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleBet/refundBet need no caller and pay by send whose failure is only logged (BlockChainCasino.sol:327,452); runs back it; owner's withdrawFunds doesn't take it out (#4338)"
  claims: "f7571626e5c1a0a6b3bb35e100e401a3f4ec9e471837e0a8621fa1ce24a84ada"
related: []
---

## What happens

BlockChainCasino stores each bettor, and the house's settle call pays its win with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet closes, the failure is only logged and the win stays with the house. The bettor can't claim it afterwards.

## Evidence

- [settleBet](https://etherscan.io/address/0x6eb0e558140025cb740f99979613a0876685f0be#code) clears the bet and pays the stored bettor through sendFunds, which only logs a failed send.
- One [0.1 ETH bet](https://etherscan.io/address/0x6eb0e558140025cb740f99979613a0876685f0be#code) is still open and anyone can refund it that way. The owner, 0xd4be0897, can pay any address with withdrawFunds, but nothing obliges it.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler. settleBet (lines 322-334) and refundBet take no caller check: settling needs the reveal, which the house holds; refunding works for any bet more than 250 blocks old. Both clear the bet first and then call sendFunds (lines 451-457), whose beneficiary.send(amount) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt.

The owner's path: withdrawFunds(beneficiary, amount) (lines 248-252), only the owner 0xd4be0897, for ETH not locked in bets. It could pay the bettor at another address, but nothing obliges it, so it does not take the contract out (the lead on #4338, 2026-12-22). A bettor can refund its own expired bet before anyone else does, but it can't settle a win without the reveal.

At the block: balance 1.937 ETH, 0.1911 ETH locked in bets; one bet of 0.1 ETH by 0xeaddae7b (no code) can be refunded; the rest is the house's.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call: refundBet by a stand-in for a third party pays the bettor while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas). settleBet was read, not run: the reveals are not public.
- Ruled out: the bettor's own claim after a failed payout: none.
- kill needs lockedInBets to be 0.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; anyone may refund or settle, and the payout send's failure is only logged; withdrawFunds is the owner's path (#4338 ruling 1).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
