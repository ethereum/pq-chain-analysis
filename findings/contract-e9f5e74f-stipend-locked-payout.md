---
id: contract-e9f5e74f-stipend-locked-payout
format: 2
title: 'Dice game pays bettors only by a send its croupier or a refund makes'
status: confirmed
severity: INFORMATIONAL
justification: 'A coded bettor''s win or refund fails and stays with the house; the owner needn''t pay it by hand.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe9f5e74fe9c4605b2962548246efee23933f6dba"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe9f5e74fe9c4605b2962548246efee23933f6dba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2"
value:
  usd: 183
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can withdraw the ETH and repay a bettor by hand.'
evidence_level: bytecode
checks:
- id: fn-settlebet
  selector: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: settleBet(uint256,bytes32)
  says: 'the croupier''s settleBet(uint256,bytes32)'
  for: [what, evidence-1, justification]
- id: fn-refundbet
  selector: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: refundBet(uint256)
  says: 'refundBet(uint256)'
  for: [what, notes]
- id: fn-withdrawfunds
  selector: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: withdrawFunds(address,uint256)
  says: 'the owner''s withdrawFunds(address,uint256)'
  for: [evidence-2, notes]
- id: real
  tx: '0x45635122aebe2be4e5667af026ece451f63aff3bfe2bf0667c2152dc53adb96c'
  to: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  ok: true
  says: 'the real payout, in block 6,950,876'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  data: '0x00000000'
  from: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  at: 6950875
  override:
    '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e':
      code: '0x3415600657005b73258744d3bf84fe52b5dc88576e6c46c3d257a91631611fe0527fe1fdb4b440afbb22158c096e1456b4a45891982fe76d00dfa3e9d248d2f50395610000527fd2be8b9300000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073e9f5e74fe9c4605b2962548246efee23933f6dba5af161200052611fe05173258744d3bf84fe52b5dc88576e6c46c3d257a9163103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a refundBet pays the stored bettor 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  data: '0x00000000'
  from: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  at: 6950875
  override:
    '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e':
      code: '0x3415600657005b73258744d3bf84fe52b5dc88576e6c46c3d257a91631611fe0527fe1fdb4b440afbb22158c096e1456b4a45891982fe76d00dfa3e9d248d2f50395610000527fd2be8b9300000000000000000000000000000000000000000000000000000000610020526000600061002460007f000000000000000000000000000000000000000000000000000000000000000073e9f5e74fe9c4605b2962548246efee23933f6dba5af161200052611fe05173258744d3bf84fe52b5dc88576e6c46c3d257a9163103612020526040612000f3'
    '0x258744d3bf84fe52b5dc88576e6c46c3d257a916':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  slot: '0x1'
  is: '0x000000000000000000000000c085f72aa0d09a9fa6c617a4cff5490ff72c93e2'
  says: 'the owner is 0xc085f72a'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe9f5e74fe9c4605b2962548246efee23933f6dba']
  is: 121957782645781950
  says: 'the contract holds 0.122 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: settleBet is croupier-only and pays by unchecked send; refundBet pays the same way; push pays 0.01 ETH and coded bettor gets nothing; 0.122 ETH held is the house's."
  claims: "97b7aeac3b077ed3ef4e6c7d76b9557ad8ca216f9d0b9bf459614bf8a1706917"
related: []
---

## What happens

This dice game stores each bettor, and only its croupier can settle a bet and pay a win. If the bettor's account has code that can't take the 2,300-gas stipend, the bet closes, the failure is only logged and the win stays with the house. The bettor can't claim it afterwards.

## Evidence

- [settleBet](https://etherscan.io/address/0xe9f5e74fe9c4605b2962548246efee23933f6dba#code) is for the croupier alone; it pays the stored bettor with a 2,300-gas transfer and ignores a failure.
- [The contract](https://etherscan.io/address/0xe9f5e74fe9c4605b2962548246efee23933f6dba#code) holds 0.122 ETH, the house's. Its owner, 0xc085f72a, can send free ETH to any address, but nothing obliges it.

## Reviewer notes

### Mechanism

settleBet(uint256,bytes32), only for the croupier 0xfd26c1f1, looks a bet up by the hash of the reveal, clears it and pays the stored bettor with a CALL that carries the 2,300-gas stipend; it ignores a failure. refundBet(uint256) is open to anyone once a bet has expired and pays the same way; the replayed payout is one.

The owner's path: withdrawFunds(address,uint256), only the owner 0xc085f72a, for ETH not set aside. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.122 ETH. The replayed payout was in block 6,950,876 (December 2018). Dormant until the house takes bets again.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,950,876), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the bettor can make: none; refundBet, open to anyone for an expired bet, pays by the same kind of transfer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
