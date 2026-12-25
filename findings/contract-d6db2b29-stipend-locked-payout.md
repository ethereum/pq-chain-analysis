---
id: contract-d6db2b29-stipend-locked-payout
format: 2
title: 'Unverified deals escrow pays its parties only by a 2,300-gas transfer'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the backend key settles a deal, by transfer to the stored parties; a party whose code can''t take it gets nothing.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd6db2b29681a1e817dd028370e27e905d7580918"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd6db2b29681a1e817dd028370e27e905d7580918#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4379
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Settle or halt each open deal before its parties'' accounts take code that can''t accept a 2,300-gas transfer.'
evidence_level: onchain
checks:
- id: halt-selector
  bytecode: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  has: '630af4cd61'
  says: 'the dispatcher has setHalted(uint256)'
  for: [what, evidence-1]
- id: finish-selector
  bytecode: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  has: '634580cc5e'
  says: 'the dispatcher has setFinished(uint256,uint256)'
  for: [what, notes]
- id: stipend
  bytecode: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  has: '6108fc60018381548110151561093357fe5b90600052602060002090600c0201600601549081150290604051600060405180830381858888f1'
  says: 'a payout is a CALL given the 2,300-gas stipend (PUSH2 0x08fc) of the amount stored in the deal (word 6 of its 12)'
  for: [what, evidence-1, justification]
- id: be
  storage: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  slot: 0
  is: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  says: 'the backend key be is 0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  for: [evidence-1, notes]
- id: be-eoa
  code: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  is: empty
  says: 'be is an account with no code'
  for: [notes]
- id: be-nonce
  nonce: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  is: 302
  says: 'be has sent 302 transactions'
  for: [notes]
- id: be-nonce-2021
  nonce: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  is: 302
  at: 12006070
  says: 'be had sent the same 302 transactions by block 12,006,070'
  for: [notes]
- id: deals-count
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x594de857'
  is: '0x0000000000000000000000000000000000000000000000000000000000000095'
  says: 'the contract has 149 deals'
  for: [notes]
- id: deal12-state
  storage: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d86'
  is: 0
  says: 'deal 12 is still in its first state'
  for: [evidence-2, notes]
- id: deal12-end
  storage: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d88'
  is: 1570090083
  says: 'deal 12 ended on 2019-10-03'
  for: [notes]
- id: deal12-amount
  storage: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d8c'
  is: 2442938179000000000
  says: 'deal 12 holds 2.442938179 ETH'
  for: [evidence-2, whose, notes]
- id: deal12-maker
  storage: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d8f'
  is: '0x317d875ca3b9f8d14f960486c0d1d1913be74e90'
  says: 'deal 12''s first party is 0x317d875ca3b9f8d14f960486c0d1d1913be74e90'
  for: [notes]
- id: deal12-taker
  storage: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d91'
  is: '0xed72a14279a1313b14133e80d9bc52324b85435b'
  says: 'deal 12''s second party is 0xed72a14279a1313b14133e80d9bc52324b85435b'
  for: [evidence-2, notes]
- id: deal12-funded
  tx: '0x49ca69e05f08280d8bfc333eeb51bb10cff10e9747644a7a50ec251f9fd905f3'
  to: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  ok: true
  says: 'the first party created deal 12 with its 2.442938179 ETH'
  for: [whose, notes]
- id: taker-eoa
  code: '0xed72a14279a1313b14133e80d9bc52324b85435b'
  is: empty
  says: 'the second party is an account with no code'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd6db2b29681a1e817dd028370e27e905d7580918']
  is: 2920243518000000000
  says: 'the contract holds 2.920243518 ETH'
  for: [whose, notes]
- id: no-own-exit
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x1147b142'
  from: '0x317d875ca3b9f8d14f960486c0d1d1913be74e90'
  reverts: true
  says: 'the only other non-view function without a deal argument always reverts'
  for: [notes]
- id: halt-ok
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x0af4cd61000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  is: '0x'
  says: 'be can halt deal 12'
  for: [what, evidence-2, justification]
- id: halt-reverts-code
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x0af4cd61000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  override:
    '0xed72a14279a1313b14133e80d9bc52324b85435b':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the second party, the same halt reverts'
  for: [what, evidence-2, justification, action]
- id: halt-reverts-sstore
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x0af4cd61000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  override:
    '0xed72a14279a1313b14133e80d9bc52324b85435b':
      code: '0x600160005500'
  reverts: true
  says: 'with code at the second party that only writes one storage slot, the halt reverts too: the payout gets only the stipend'
  for: [what, justification]
- id: halt-ok-stop
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x0af4cd61000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  override:
    '0xed72a14279a1313b14133e80d9bc52324b85435b':
      code: '0x00'
  is: '0x'
  says: 'with code that only stops, it succeeds'
  for: [what, justification]
- id: halt-other
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x0af4cd61000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x317d875ca3b9f8d14f960486c0d1d1913be74e90'
  reverts: true
  says: 'the first party cannot halt it'
  for: [what, evidence-1, justification]
- id: halt-taker
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x0af4cd61000000000000000000000000000000000000000000000000000000000000000c'
  from: '0xed72a14279a1313b14133e80d9bc52324b85435b'
  reverts: true
  says: 'nor can the second party'
  for: [what, evidence-1, justification]
- id: verify-ok
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x2d9de472000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  is: '0x'
  says: 'be can mark deal 12 verified'
  for: [notes]
- id: finish-ok
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x4580cc5e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000b6035913'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  override:
    '0xd6db2b29681a1e817dd028370e27e905d7580918':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d86': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: 'once deal 12 is verified, be can finish it at a value between its bounds'
  for: [notes]
- id: finish-reverts-maker
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x4580cc5e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000b6035913'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  override:
    '0xd6db2b29681a1e817dd028370e27e905d7580918':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d86': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x317d875ca3b9f8d14f960486c0d1d1913be74e90':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the first party, the finish reverts'
  for: [notes]
- id: finish-reverts-taker
  call: '0xd6db2b29681a1e817dd028370e27e905d7580918'
  data: '0x4580cc5e000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000b6035913'
  from: '0x873a2832898b17b5c12355769a7e2dae6c2f92f7'
  override:
    '0xd6db2b29681a1e817dd028370e27e905d7580918':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0d86': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xed72a14279a1313b14133e80d9bc52324b85435b':
      code: '0x600080fd'
  reverts: true
  says: 'with revert-only code at the second party, it reverts too'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setHalted and setFinished are be-only and pay the stored parties by 2,300-gas calls; be is fixed and live; with revert-only code at a party it reverts; deal 12 holds 2.44 ETH."
  claims: "c0836cf33b867f3316d7cf7c6019590559fc734009751fa79015214e7d8a4716"
related: []
---

## What happens

This unverified contract escrows ETH for two-party deals. Only a fixed backend key settles a deal, paying the stored parties with 2,300-gas transfers. If a party's account has code that can't take the stipend, the settlement reverts and the deal's ETH stays.

## Evidence

- [setHalted and setFinished](https://etherscan.io/address/0xd6db2b29681a1e817dd028370e27e905d7580918#code) run only for the backend key and pay the stored parties with 2,300-gas calls; neither party can withdraw.
- Deal 12 holds 2.44 ETH: [setHalted](https://etherscan.io/address/0xd6db2b29681a1e817dd028370e27e905d7580918#code) from the backend key succeeds and reverts with revert-only code at the paid party.

## Reviewer notes

### Mechanism

Read from bytecode and a decompilation. Deals are a 12-word struct array at slot 1: state, start, end, a count, two price bounds, the amount, a type, and two named parties at words 9 and 11. Anyone creates a deal with 0xc0eaded2, sending exactly the amount. setVerified, setHalted and setFinished require msg.sender to be be (slot 0), which no function changes. setHalted pays the second party the whole amount; setFinished, on a verified deal, splits the amount between the two parties by a closing value within the bounds. Every payout is a CALL with the 2,300-gas stipend, and a failed one reverts the whole call, so the deal stays. 0x1147b142 always reverts; nothing else moves ETH. Not a proxy.

At block 26,660,000 the contract holds 2.920243518 ETH. Deal 12, funded on 2019-09-03 by its first party 0x317d875ca3b9f8d14f960486c0d1d1913be74e90 and ended on 2019-10-03, is still in its first state with 2.442938179 ETH; its second party 0xed72a14279a1313b14133e80d9bc52324b85435b has no code. The balance is held for deal parties, so it is the users'. be 0x873a2832898b17b5c12355769a7e2dae6c2f92f7 has no code and the same nonce, 302, at block 12,006,070 (March 2021): the path is dormant, but a quiet key is presumed live and can still settle.

### Checks

- Header facts: this address alone, at block 26,660,000.
- setHalted(12) from be returns; with revert-only code at the second party, or code that writes one storage slot, it reverts; with code that only stops it returns; from either party it reverts.
- setVerified(12) from be returns. With deal 12 marked verified, setFinished(12, 3,053,672,723) from be returns, and reverts with revert-only code at either party.
- All five CALLs in the code carry PUSH2 0x08fc. Word 6 of the 149 deals, read at the block: 11 deals hold ETH (deal 12 with 2.44 ETH, deal 78 with 0.38 ETH, nine smaller), and their sum equals the balance.
- Ruled out: an own exit for either party (no withdraw; 0x1147b142 reverts); be cannot be changed; no upgrade path.
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant backend key be does not take it out.
- 2026-12-24: #5097: at 26,690,000, 3 accounts are owed or hold value; none has code at 26,699,774.
