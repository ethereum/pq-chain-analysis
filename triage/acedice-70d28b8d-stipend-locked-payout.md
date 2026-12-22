---
id: acedice-70d28b8d-stipend-locked-payout
format: 2
title: 'AceDice drops an expired bet''s refund when the bettor''s code refuses it'
status: candidate
severity: INFORMATIONAL
justification: 'Anyone may refund an expired bet, by unchecked send; if the bettor has code, the refund is only logged and it is lost.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df"
  name: "AceDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xae113b2fa9df869e45f9578ea8b02e0bc30ed7ac"
value:
  usd: 452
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
  source: '0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df'
  file: AceDice.sol
  line: 305
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df'
  file: AceDice.sol
  line: 582
  has: 'if (beneficiary.send(amount)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b735e2e95ba53d6fce42b991ebf397e055fa89bf80031611fe0527fe1fdb4b4662736f7720b9d261f88690de3aad95c93620ef36079982fbf47e3ae610000527fa6160f4f00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007370d28b8d6c19f3074a3edf3033f0defa7a4ce4df5af161200052611fe051735e2e95ba53d6fce42b991ebf397e055fa89bf8003103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: 'a third party''s refund pays the stored bettor 0.05 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b735e2e95ba53d6fce42b991ebf397e055fa89bf80031611fe0527fe1fdb4b4662736f7720b9d261f88690de3aad95c93620ef36079982fbf47e3ae610000527fa6160f4f00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007370d28b8d6c19f3074a3edf3033f0defa7a4ce4df5af161200052611fe051735e2e95ba53d6fce42b991ebf397e055fa89bf8003103612020526040612000f3'
    '0x5e2e95ba53d6fce42b991ebf397e055fa89bf800':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x5e2e95ba53d6fce42b991ebf397e055fa89bf800'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df']
  is: 301763399300203202
  says: 'the contract holds 0.3018 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

AceDice takes bets that the house settles. Once a bet has expired, anyone can call refundBet, which closes it and returns the stake with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet still closes and the stake is no longer owed.

## Evidence

- [refundBet](https://etherscan.io/address/0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df#code) is open to anyone: it clears the bet first, then sends the stake to the stored bettor, and only logs a failed send.
- [The contract](https://etherscan.io/address/0x70d28b8d6c19f3074a3edf3033f0defa7a4ce4df#code) holds 0.3018 ETH. 4 expired bets, 0.17 ETH in all, can be refunded now; the simulated one is 0.05 ETH to 0x5e2e95ba.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 305). refundBet has no check of the caller: for a bet more than 250 blocks old it sets bet.amount to 0, lowers lockedInBets and calls sendFunds, whose send (line 582) carries only the 2,300-gas stipend; on failure it emits FailedPayment and returns. Nothing keeps the debt. settleBet pays a win the same way.

At the block: balance 0.3018 ETH. The refundable bets were found by listing every bet in the contract's transactions that was neither settled nor refunded, and running the refund of each at the block: 0.17 ETH in 4 bets of 2 bettors. The simulated bet was placed in block 7,001,808 by 0x5e2e95ba53d6fce42b991ebf397e055fa89bf800 (no code). The bettor can make the call itself, which works if its account's code takes a 2,300-gas transfer once warm, but anyone else can make it first. The contract's last transaction before the scan was in block 17,320,755: dormant, but the refund needs nobody at the house.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after a failed refund: none.
- Ruled out: an owner path: withdrawFunds lets the house pay any address from ETH not set aside for bets, but nothing obliges it, so this does not take the contract out (the lead on #4338, 2026-12-22).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can refund its expired bets, and a refused refund is not kept.
