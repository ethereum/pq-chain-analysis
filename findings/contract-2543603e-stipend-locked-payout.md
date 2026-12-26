---
id: contract-2543603e-stipend-locked-payout
format: 2
title: 'Dice game pays bettors only by a send its operator makes'
status: confirmed
severity: INFORMATIONAL
justification: 'A failed payout to a coded bettor is only logged and the ETH stays with the house; the owner needn''t pay it by hand.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2543603ef7b630508fb26123cb249aec6f1ccbc5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2543603ef7b630508fb26123cb249aec6f1ccbc5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2462bd309422aa01756d6767df3aee6a590a409e"
value:
  usd: 9775
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can repay a bettor by hand with withdrawFunds.'
evidence_level: bytecode
checks:
- id: fn-settlebet
  selector: '0x2543603ef7b630508fb26123cb249aec6f1ccbc5'
  fn: settleBet(uint256)
  says: 'the code has settleBet(uint256)'
  for: [what, evidence-1, justification]
- id: fn-withdrawfunds
  selector: '0x2543603ef7b630508fb26123cb249aec6f1ccbc5'
  fn: withdrawFunds(address,uint256)
  says: 'the code has withdrawFunds(address,uint256)'
  for: [evidence-2, notes]
- id: real
  tx: '0x35de05ea134afaa9110874ec68d79ec35c01762be24d5de0d20e06b2651a7365'
  to: '0x2543603ef7b630508fb26123cb249aec6f1ccbc5'
  ok: true
  says: 'the real payout, in block 9,616,963'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  data: '0x00000000'
  from: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  at: 9616962
  override:
    '0x2462bd309422aa01756d6767df3aee6a590a409e':
      code: '0x73c56a0a50802b07eb26910bc77a92c7280c1314f931611fe0527f16fd381a273368585eb7aa73a344cc65325ad58d255dfaf36994a670eab26bc7610000527f5c3e7d4600000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000732543603ef7b630508fb26123cb249aec6f1ccbc55af161200052611fe05173c56a0a50802b07eb26910bc77a92c7280c1314f93103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000044ec327ca48000'
  says: 'the operator''s settleBet pays the stored bettor 0.0194 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  data: '0x00000000'
  from: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  at: 9616962
  override:
    '0x2462bd309422aa01756d6767df3aee6a590a409e':
      code: '0x73c56a0a50802b07eb26910bc77a92c7280c1314f931611fe0527f16fd381a273368585eb7aa73a344cc65325ad58d255dfaf36994a670eab26bc7610000527f5c3e7d4600000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000732543603ef7b630508fb26123cb249aec6f1ccbc55af161200052611fe05173c56a0a50802b07eb26910bc77a92c7280c1314f93103612020526040612000f3'
    '0xc56a0a50802b07eb26910bc77a92c7280c1314f9':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: operator
  call: '0x2543603ef7b630508fb26123cb249aec6f1ccbc5'
  fn: croupier()(address)
  is: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  says: 'only 0x2462bd30 can settle'
  for: [evidence-1, evidence-2, justification, notes]
- id: owner
  call: '0x2543603ef7b630508fb26123cb249aec6f1ccbc5'
  fn: owner()(address)
  is: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  says: 'the owner is the same account'
  for: [evidence-2, notes]
- id: locked
  call: '0x2543603ef7b630508fb26123cb249aec6f1ccbc5'
  fn: lockedInBets()(uint256)
  is: 198000000000000000
  says: '0.198 ETH is set aside for open bets'
  for: [evidence-2, whose, notes]
- id: op-nonce
  nonce: '0x2462bd309422aa01756d6767df3aee6a590a409e'
  is: 1470
  says: 'the operator has sent 1,470 transactions'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2543603ef7b630508fb26123cb249aec6f1ccbc5']
  is: 6519579999999999260
  says: 'the contract holds 6.5196 ETH'
  for: [evidence-2, whose, notes]
- id: push-other
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c56a0a50802b07eb26910bc77a92c7280c1314f931611fe0527f16fd381a273368585eb7aa73a344cc65325ad58d255dfaf36994a670eab26bc7610000527f5c3e7d4600000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000732543603ef7b630508fb26123cb249aec6f1ccbc55af161200052611fe05173c56a0a50802b07eb26910bc77a92c7280c1314f93103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same settleBet from another account fails and pays nothing: only the croupier can send it'
  for: [what, evidence-1, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: settleBet pays the stored bettor by send whose failure is only logged; runs: paid without code, nothing with code, and fails from a non-croupier; owner's withdrawFunds is not an obligation"
  claims: "ee92a561f2cd114df591af9bfff6ba2cad98ec37b3a0fd81dc746efcfe35068d"
related: []
---

## What happens

This dice game stores each bettor, and only its operator can settle a bet and pay the win, with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet closes, the failure is only logged and the win stays with the house. The bettor can't settle or claim.

## Evidence

- [settleBet](https://etherscan.io/address/0x2543603ef7b630508fb26123cb249aec6f1ccbc5#code) is for the operator alone; it closes the bet and sends the win to the stored bettor, going on when the send fails.
- [The contract](https://etherscan.io/address/0x2543603ef7b630508fb26123cb249aec6f1ccbc5#code) holds 6.5196 ETH, 0.198 ETH of it for open bets. Its owner, 0x2462bd30, can pay any address, but nothing obliges it.

## Reviewer notes

### Mechanism

settleBet(uint256) (0x16fd381a) requires the croupier, looks the bet up by the hash of the reveal, clears it, and pays the stored bettor with a 2,300-gas CALL. If it fails the contract emits FailedPayment and goes on; no record of the debt is left.

The owner's path: withdrawFunds(address,uint256), only the owner 0x2462bd30 (also the croupier). Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 6.5196 ETH, lockedInBets 0.198 ETH; the rest is the house's. The last bet was settled in block 9,616,963 (March 2020). The operator's nonce is 1,470 at the block and at block 20,000,000: quiet, presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code.
- Executed as a read-only call on the state before a real payout, with a stand-in for its sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a refund the bettor can call: none in the code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; a run from another account shows only the croupier can settle.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
