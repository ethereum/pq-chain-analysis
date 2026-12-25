---
id: etherdice-b7fc894f-stipend-locked-payout
format: 2
title: 'EtherDice pays bettors by transfers its croupier or a refund sends'
status: confirmed
severity: INFORMATIONAL
justification: 'A coded bettor''s payout or refund reverts and its stake stays locked in the house; the owner needn''t pay it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb7fc894f2b6764e114362d303e491709a85c01c2"
  name: "EtherDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7fc894f2b6764e114362d303e491709a85c01c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb477aceb6262b12a3c7b2445027a072f95c75bd3"
value:
  usd: 895
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; the owner can withdraw free ETH only to the exchange address, not to a bettor.'
evidence_level: source
checks:
- id: record
  source: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  file: EtherDice.sol
  line: 274
  has: 'bet.gambler = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  file: EtherDice.sol
  line: 342
  has: 'gambler.transfer(diceWin == 0 ? 1 wei : diceWin);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x05b1a730a2ea3e30c4cd67fc6f5f769658e423687e08955e630d998a2dec7d75'
  to: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  ok: true
  says: 'the real payout, in block 7,482,914'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x9b5d687d96d0dadc5217b96bab029999da345e8c'
  data: '0x00000000'
  from: '0x9b5d687d96d0dadc5217b96bab029999da345e8c'
  at: 7482913
  override:
    '0x9b5d687d96d0dadc5217b96bab029999da345e8c':
      code: '0x3415600657005b73e1f6819f61358a407ab2d4b24532a313eae96a1131611fe0527fca722cdc13f5b36d31f3a0c5d1505977c578552e127e556bd7bba903a395c3e9610000527f53b5ca34f75adf979ea8d2978d47a9e6a666bb2c3cf7794514cf07ab6a106a9c610020527fe22d124500000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073b7fc894f2b6764e114362d303e491709a85c01c25af161200052611fe05173e1f6819f61358a407ab2d4b24532a313eae96a113103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'the croupier''s settleBet pays the stored bettor'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x9b5d687d96d0dadc5217b96bab029999da345e8c'
  data: '0x00000000'
  from: '0x9b5d687d96d0dadc5217b96bab029999da345e8c'
  at: 7482913
  override:
    '0x9b5d687d96d0dadc5217b96bab029999da345e8c':
      code: '0x3415600657005b73e1f6819f61358a407ab2d4b24532a313eae96a1131611fe0527fca722cdc13f5b36d31f3a0c5d1505977c578552e127e556bd7bba903a395c3e9610000527f53b5ca34f75adf979ea8d2978d47a9e6a666bb2c3cf7794514cf07ab6a106a9c610020527fe22d124500000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073b7fc894f2b6764e114362d303e491709a85c01c25af161200052611fe05173e1f6819f61358a407ab2d4b24532a313eae96a113103612020526040612000f3'
    '0xe1f6819f61358a407ab2d4b24532a313eae96a11':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: croupier
  call: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  fn: croupier()(address)
  is: '0x9b5d687d96d0dadc5217b96bab029999da345e8c'
  says: 'only 0x9b5d687d can settle'
  for: [evidence-1, justification, notes]
- id: owner
  call: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  fn: owner()(address)
  is: '0xb477aceb6262b12a3c7b2445027a072f95c75bd3'
  says: 'the owner is 0xb477aceb'
  for: [notes]
- id: exchange
  call: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  fn: exchange()(address)
  is: '0x89df456bb9ef0f7bf7718389b150d6161c9e0431'
  says: 'withdrawals go to a stored exchange address'
  for: [action, notes]
- id: locked
  call: '0xb7fc894f2b6764e114362d303e491709a85c01c2'
  fn: lockedInBets()(uint256)
  is: 0
  says: 'no bet is open'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb7fc894f2b6764e114362d303e491709a85c01c2']
  is: 597062053961507372
  says: 'the contract holds 0.5971 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleBet is croupier-only and refundBet open, both pay by transfer; push pays and coded bettor reverts; lockedInBets 0, balance 0.5971 ETH is the house's."
  claims: "ecc99e0923876fe2cbb49c9fd1a39b8fd2e4c09897256cd81dc09b965d36bd34"
related: []
---

## What happens

EtherDice stores each bettor, and the house's settle call pays its win with transfer. If the bettor's account has code that can't take the 2,300-gas stipend, neither the settlement nor the refund goes through, and the stake and the win stay in the contract.

## Evidence

- [settleBet and refundBet](https://etherscan.io/address/0xb7fc894f2b6764e114362d303e491709a85c01c2#code) pay the stored bettor with transfer, and only the croupier can settle; a refusal reverts the call.
- [The contract](https://etherscan.io/address/0xb7fc894f2b6764e114362d303e491709a85c01c2#code) holds 0.5971 ETH and no open bet. New bets need a commit signed by the house.

## Reviewer notes

### Mechanism

placeBet stores msg.sender as bet.gambler (line 274); it needs a commit signed by the house. settleBet (croupier 0x9b5d687d only) and refundBet (anyone, once the bet has expired) clear the bet and pay it with transfer (line 342), so a refusal undoes everything and lockedInBets stays up.

The owner's path: withdrawFunds(amount), only the owner 0xb477aceb, sends free ETH to the stored exchange address; it can't touch ETH locked in bets.

At the block: balance 0.5971 ETH, lockedInBets 0: nothing is owed. Dormant until the house signs a new bet; the replayed payout, in block 7,482,914, was a lost bet's 1 wei.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 7,482,914), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bettor can make: none; refundBet pays by the same transfer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
