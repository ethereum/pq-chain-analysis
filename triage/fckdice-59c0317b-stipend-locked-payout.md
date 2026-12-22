---
id: fckdice-59c0317b-stipend-locked-payout
format: 2
title: 'FckDice drops an expired bet''s refund when the bettor''s code refuses it'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; if the bettor has code, the refund is only logged and it is lost.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x59c0317bc19d0d582928724491d928dfbbcf68f7"
  name: "FckDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x59c0317bc19d0d582928724491d928dfbbcf68f7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 225
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Bettors: refund an expired bet before the account takes code that can''t take 2,300 gas. Team: keep a failed refund owed.'
evidence_level: source
checks:
- id: record
  source: '0x59c0317bc19d0d582928724491d928dfbbcf68f7'
  file: FckDice.sol
  line: 338
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x59c0317bc19d0d582928724491d928dfbbcf68f7'
  file: FckDice.sol
  line: 489
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73bbcbc4e4c4319820bfcb8beb8fe72840caa17a4731611fe0527fe1fdb4b4092c095e7db859b757efc8c76a4a74eb0cb5f30b853f7b40c321f010610000527f324d1bf000000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007359c0317bc19d0d582928724491d928dfbbcf68f75af161200052611fe05173bbcbc4e4c4319820bfcb8beb8fe72840caa17a473103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s refund pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73bbcbc4e4c4319820bfcb8beb8fe72840caa17a4731611fe0527fe1fdb4b4092c095e7db859b757efc8c76a4a74eb0cb5f30b853f7b40c321f010610000527f324d1bf000000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007359c0317bc19d0d582928724491d928dfbbcf68f75af161200052611fe05173bbcbc4e4c4319820bfcb8beb8fe72840caa17a473103612020526040612000f3'
    '0xbbcbc4e4c4319820bfcb8beb8fe72840caa17a47':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xbbcbc4e4c4319820bfcb8beb8fe72840caa17a47'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x59c0317bc19d0d582928724491d928dfbbcf68f7']
  is: 150000000000000000
  says: 'the contract holds 0.15 ETH'
  for: [evidence-2, whose, notes]
- id: parent-code
  code: '0x273567205659bc007124e228ed8505aa025bac00'
  is: contract
  bytes: 8978
  says: 'the carded FckDice contract has the same code size'
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: [fckdice-27356720-stipend-locked-payout]
---

## What happens

FckDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes and the stake is no longer owed.

## Evidence

- [refundBet](https://etherscan.io/address/0x59c0317bc19d0d582928724491d928dfbbcf68f7#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0x59c0317bc19d0d582928724491d928dfbbcf68f7#code) holds 0.15 ETH. 5 expired bets, 0.05 ETH in all, can be refunded now; the simulated one is 0.01 ETH to 0xbbcbc4e4.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 338). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 489) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. settleBet pays a win the same way.

At the block: balance 0.15 ETH. The refundable bets are what is left of every bet in the contract's Commit events after the settled and refunded ones, each read with getBetInfo and refunded in a simulation at the block: 0.05 ETH in 5 bets. The simulated bet was placed in block 9,310,132 by 0xbbcbc4e4c4319820bfcb8beb8fe72840caa17a47 (no code). Four of the open bets are from 0x076a64f4, which also deployed the copy 0x42055510, so they look like the makers' own tests; the fifth, the simulated one, is from another account. The contract's last transaction was in block 9,310,132: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Same runtime code hash as the carded FckDice contract 0x27356720, read from the node at the block, and the same verified source text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4546: filed as a candidate under PQ-40: a copy in use of the code of fckdice-27356720-stipend-locked-payout, with refundable bets of its own.
