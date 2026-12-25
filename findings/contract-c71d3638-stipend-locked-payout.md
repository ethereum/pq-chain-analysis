---
id: contract-c71d3638-stipend-locked-payout
format: 2
title: 'Plasma chain pays exits only by a send that others trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may run the payout and loses nothing if it fails; a coded user''s exit is cleared and unpaid. Dormant today.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9"
value:
  usd: 1593
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Exiting users: keep the account free of code that can''t take 2,300 gas until the exit is paid.'
evidence_level: bytecode
checks:
- id: finalize-fn
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: finalizeExits(uint256)
  says: 'the code has finalizeExits(uint256)'
  for: [what, evidence-1, justification]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c866287faa281419847b2bb37817097c4d59eb9a31611fe0527f7bcce11700000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f000000000000000000000000000000000000000000000000000000000000000073c71d3638e2f14c115eb53163ae97ae76eae9d7f65af161200052611fe05173c866287faa281419847b2bb37817097c4d59eb9a3103612020526040612000f3'
    '0x901b54bed1d12a7780242965ba9c373880957317':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf9': '0x0000000000000000000000000000000000000000000500000000000000000000'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cfa': '0x0000000000000000000000000000000000000000000600000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000d529ae9e860000'
  says: 'with two more exits in the queue, a third party''s finalizeExits pays 0xc866287f its 0.06 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73c866287faa281419847b2bb37817097c4d59eb9a31611fe0527f7bcce11700000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f000000000000000000000000000000000000000000000000000000000000000073c71d3638e2f14c115eb53163ae97ae76eae9d7f65af161200052611fe05173c866287faa281419847b2bb37817097c4d59eb9a3103612020526040612000f3'
    '0x901b54bed1d12a7780242965ba9c373880957317':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf9': '0x0000000000000000000000000000000000000000000500000000000000000000'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cfa': '0x0000000000000000000000000000000000000000000600000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0xc866287faa281419847b2bb37817097c4d59eb9a':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: closed-now
  call: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: finalizeExits(uint256)
  args: [1]
  reverts: true
  says: 'with the queue empty, finalizeExits reverts today'
  for: [evidence-2, notes]
- id: queue
  storage: '0x901b54bed1d12a7780242965ba9c373880957317'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the queue counts no exits'
  for: [evidence-2, notes]
- id: stale
  storage: '0x901b54bed1d12a7780242965ba9c373880957317'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8'
  is: '0x0055200eec8c69e8293ad07bf3c9f9c6956d314bba4a090000000b0000000000'
  says: 'a stale copy of the exit is still in the queue''s array'
  for: [notes]
- id: admin
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x7'
  is: '0x0000000000000000000000000ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  says: 'the admin is 0x0ee0d3f8'
  for: [notes]
- id: exiter-code
  code: '0xc866287faa281419847b2bb37817097c4d59eb9a'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: admin-code
  code: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6']
  is: 1062500000000000000
  says: 'the contract holds 1.0625 ETH'
  for: [whose, notes]
- id: send-exit
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: '6108fc829081150290604051600060405180830381858888f1935050505050'
  says: 'at 0x3f7b an exit is paid by a CALL with gas 2,300 if it carries value; the result is popped'
  for: [what, evidence-1, justification, notes]
- id: send-batch
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: '6108fc839081150290604051600060405180830381858888f1935050505050'
  says: 'at 0x485a batch exits are paid the same way'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: finalizeExits has no caller check; sends at 0x3f7b/0x485a carry only the stipend, result popped; with two more exits a run pays 0xc866287f 0.06 ETH; dormant, empty queue (#4338 r5)"
  claims: "8e275e379f76490eb43842df7422301ea4da26213c066a903a74e170fdaa84ee"
related: []
---

## What happens

This Plasma contract pays users who leave the chain with send, in a call anyone can make once their exit is due. If the user's account has code that can't take the 2,300-gas stipend, the exit is marked done and the ETH stays. One user is owed 0.06 ETH; the payout is dormant now.

## Evidence

- [finalizeExits](https://etherscan.io/address/0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6#code) has no caller check; it clears each due exit, then pays the stored user with a send whose result it ignores.
- Dormant: the [exit queue](https://etherscan.io/address/0x901b54bed1d12a7780242965ba9c373880957317#code) counts no exits now. When two more users start exits, the 0.06 ETH owed to 0xc866287f comes due again.

## Reviewer notes

### Mechanism

finalizeExits(uint256) (0x7bcce117) walks the priority queue 0x901b54be. For each due exit it clears the record and pays the exit's owner its amount and bond with a CALL at offset 0x3f7b that carries only the 2,300-gas stipend; the result is popped. A second loop at 0x485a pays batch exits the same way. The payee is the account that started the exit.

Reopening condition: other users' exits. 0xc866287f (no code) is owed 0.06 ETH: with two more exits queued, a third party's finalizeExits pays it. The queue does not compact its array, so a stale copy in slot 2 returns to the head once two more exits are queued; anyone with a deposit can start one. Filed as dormant on the lead's ruling (#4338, 2026-12-22).

At the block: 1.0625 ETH, 0.06 ETH of it this exit's. The admin is 0x0ee0d3f8 (slot 7).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified; offsets are of the runtime code.
- Executed as a read-only call on changed state: two more entries written into the queue. The full sequence (two real exits, seven days) was not run.
- The contract's other card is about signatures checked again at exit; this one is the payout itself.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed as dormant (#4338 ruling 5); the sends at 0x3f7b and 0x485a checked in the runtime code; unbacked sentences dropped (the 2018 blocks, the deployer's 1 ETH, and two selectors read as a module and an account), and the action no longer names a module.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
