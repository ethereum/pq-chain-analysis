---
id: contract-01d1e055-stipend-locked-payout
format: 2
title: 'Name-trading escrow refunds buyers only by a transfer its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only an operator can refund a buyer, by transfer; a coded buyer''s refund fails, and nothing obliges the operator.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2678
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Refund with call, or let buyers claim; until then an operator can withdraw the ETH and repay a coded buyer by hand.'
evidence_level: bytecode
checks:
- id: fn-3f1c2135
  bytecode: '0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407'
  has: '0x633f1c2135'
  says: 'the code has the refund function 0x3f1c2135'
  for: [what, evidence-1, justification]
- id: fn-withdraw
  selector: '0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407'
  fn: withdraw()
  says: 'the code has withdraw()'
  for: [evidence-2, notes]
- id: real
  tx: '0x2614b3beab269b3238b9039dac7b8b0b48c9c00305a4cf410c12bb1ee78342a0'
  to: '0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407'
  ok: true
  says: 'the real payout, in block 6,214,540'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x990ed5c7963e761e367ac45f2780c274ad1710b8'
  data: '0x00000000'
  from: '0x990ed5c7963e761e367ac45f2780c274ad1710b8'
  at: 6214539
  override:
    '0x990ed5c7963e761e367ac45f2780c274ad1710b8':
      code: '0x73815a6a6a2936f2af74bc403e0600f7e8f337d6fd31611fe0527f3f1c213500000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f00000020766e36626e66777a6d36367767613877316831376365363230743079610040527f3177676c00000000000000000000000000000000000000000000000000000000610060526000600061006460007f00000000000000000000000000000000000000000000000000000000000000007301d1e05589ed1d85ef28c9dc6526cbd5af41a4075af161200052611fe05173815a6a6a2936f2af74bc403e0600f7e8f337d6fd3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'the operator''s refund pays the stored buyer 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x990ed5c7963e761e367ac45f2780c274ad1710b8'
  data: '0x00000000'
  from: '0x990ed5c7963e761e367ac45f2780c274ad1710b8'
  at: 6214539
  override:
    '0x990ed5c7963e761e367ac45f2780c274ad1710b8':
      code: '0x73815a6a6a2936f2af74bc403e0600f7e8f337d6fd31611fe0527f3f1c213500000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f00000020766e36626e66777a6d36367767613877316831376365363230743079610040527f3177676c00000000000000000000000000000000000000000000000000000000610060526000600061006460007f00000000000000000000000000000000000000000000000000000000000000007301d1e05589ed1d85ef28c9dc6526cbd5af41a4075af161200052611fe05173815a6a6a2936f2af74bc403e0600f7e8f337d6fd3103612020526040612000f3'
    '0x815a6a6a2936f2af74bc403e0600f7e8f337d6fd':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: records
  storage: '0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407'
  slot: '0x2'
  is: '0x000000000000000000000000cc111ac55b0ac94e6cb5fa13d9f95e30b6e700b6'
  says: 'the contract that keeps the trade records is 0xcc111ac5'
  for: [notes]
- id: op-nonce
  nonce: '0x990ed5c7963e761e367ac45f2780c274ad1710b8'
  is: 294
  says: 'the operator has sent 294 transactions'
  for: [notes]
- id: records-code
  code: '0xcc111ac55b0ac94e6cb5fa13d9f95e30b6e700b6'
  is: contract
  says: 'the record contract has code'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407']
  is: 1786100000000000000
  says: 'the contract holds 1.7861 ETH'
  for: [evidence-2, whose, notes]
- id: open-trade
  call: "0xcc111ac55b0ac94e6cb5fa13d9f95e30b6e700b6"
  data: "0x67a0204f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002033693333346936327473726f6e746d726e33337a7a673063786d76306231316b"
  from: "0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407"
  is: "0x00000000000000000000000021bb0ff151a32d265b8805ef4333b5cc177ed689000000000000000000000000000000000000000000000000002386f26fc1000000000000000000000000000000000000000000000000000000000000005ef73f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  says: "a trade's record: buyer 0x21bb0ff1, 0.01 ETH, and settled still 0"
  for: [whose, evidence-2, notes]
- id: settled-trade
  call: "0xcc111ac55b0ac94e6cb5fa13d9f95e30b6e700b6"
  data: "0x67a0204f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000206d64396e6c74666875326b756977776432717a6b7964787a75686e7936746e36"
  from: "0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407"
  is: "0x0000000000000000000000001d62cf8353f0abf24fe71f021491a9d03ed59d2d0000000000000000000000000000000000000000000000000494654067e1000000000000000000000000000000000000000000000000000000000000005cd6de00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: "the record of a settled trade ends in 1"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29dd2-117d-7322-92a0-00fc0653b705, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the operator-only refund fails for a coded buyer; open-trade/settled-trade show the record form behind the 0.25 ETH of 19 open requests."
  claims: "1da855ce12fa08f3d53bf113d15143bb9181a165d5b816bc9016c8d971e5e17d"
related: []
---

## What happens

This escrow holds what buyers pay in trades of off-chain names until its operator settles them. A refund goes to the stored buyer with transfer, and only an operator can send it. If the buyer's account has code that can't take the 2,300-gas stipend, the refund reverts and the ETH stays here.

## Evidence

- [The refund function](https://etherscan.io/address/0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407#code) is for operators alone and pays the buyer stored in the trade's record with transfer; a refusal reverts it.
- [The contract](https://etherscan.io/address/0x01d1e05589ed1d85ef28c9dc6526cbd5af41a407#code) holds 1.7861 ETH, 0.25 of it for 19 requests never settled. An operator can withdraw it all and repay buyers from there, but need not.

## Reviewer notes

### Mechanism

Buyers pay ETH into a trade identified by a text id (0x02d961e1, 0x9ff56777, 0x3e8b753e). 0x3f1c2135(id), operators only, reads the trade from the record contract 0xcc111ac5, and pays the account and amount stored there with a CALL that carries the 2,300-gas stipend; a failure reverts. The other payout, 0x9484de9a, pays an address the operator gives in the call, so a seller with code can name another account; it is not the issue here. No function lets a buyer take its ETH back.

The operator's path: withdraw(), operators only (0x990ed5c7 sent all payouts), sends the whole balance to the caller. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 1.7861 ETH. The last payout was in block 9,319,925 (January 2020). The operator's nonce is 294 at the block and at block 20,000,000: quiet, presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code.
- Executed as a read-only call on the state before a real payout, with a stand-in for its sender: the push pays the account while it has no code, and the call fails once it has code that writes storage (over 2,300 gas).
- Whose the 1.7861 ETH is: XATU lists 89 paid requests (2.88 ETH), each with its id in the call. The record contract still has 19 of them unsettled at the block: 15 trades (0.15 ETH), 3 of the 0.03 ETH requests (0.09 ETH) and 1 recovery (0.01 ETH), 0.25 ETH in all (`open-trade`, `settled-trade` for the record's form). The other 70 are settled, so 1.5361 ETH is not recorded for any buyer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4544: the question answered: 0.25 ETH belongs to 19 unsettled requests. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
