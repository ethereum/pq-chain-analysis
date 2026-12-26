---
id: lineoftransfers-1f313e10-stipend-locked-payout
format: 2
title: 'One payee''s code stops LineOfTransfers'' queue of payments for good'
status: confirmed
severity: INFORMATIONAL
justification: 'The queue pays one entry after another by transfer on any call; a coded payee at its head makes every call revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1f313e1015d362a50a16a479f857637bbb36a353"
  name: "LineOfTransfers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f313e1015d362a50a16a479f857637bbb36a353#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5bf2395e467085cb834e232512ea1f20b4b8fd37"
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Trigger the payment before the payee''s account takes code that can''t take 2,300 gas; the queue can''t skip an entry.'
evidence_level: source
checks:
- id: record
  source: '0x1f313e1015d362a50a16a479f857637bbb36a353'
  file: LineOfTransfers.sol
  line: 60
  has: 'accounts.push(_accounts[i]);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x1f313e1015d362a50a16a479f857637bbb36a353'
  file: LineOfTransfers.sol
  line: 38
  has: 'accounts[index].transfer(amount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b73eab4c5e408d28a80db5305d1f66305903b0ceaab31611fe0527f53fafd1500000000000000000000000000000000000000000000000000000000610000527f0000000100000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000731f313e1015d362a50a16a479f857637bbb36a3535af161200052611fe05173eab4c5e408d28a80db5305d1f66305903b0ceaab3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000028d294a8f44600'
  says: 'a third party''s makeTransfer pays the head of the queue 0.0115 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b73eab4c5e408d28a80db5305d1f66305903b0ceaab31611fe0527f53fafd1500000000000000000000000000000000000000000000000000000000610000527f0000000100000000000000000000000000000000000000000000000000000000610020526000600061002460007f0000000000000000000000000000000000000000000000000000000000000000731f313e1015d362a50a16a479f857637bbb36a3535af161200052611fe05173eab4c5e408d28a80db5305d1f66305903b0ceaab3103612020526040612000f3'
    '0xeab4c5e408d28a80db5305d1f66305903b0ceaab':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: pointer
  storage: '0x1f313e1015d362a50a16a479f857637bbb36a353'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000035'
  says: 'the pointer is at entry 53'
  for: [evidence-2, notes]
- id: count
  storage: '0x1f313e1015d362a50a16a479f857637bbb36a353'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000036'
  says: '54 entries are stored'
  for: [notes]
- id: payee-code
  code: '0xeab4c5e408d28a80db5305d1f66305903b0ceaab'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1f313e1015d362a50a16a479f857637bbb36a353']
  is: 15748003999999999
  says: 'the contract holds 0.0157 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29d7f-8f16-773c-95ea-6350136da2ff, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makeTransfer pays the head 0.0115 ETH with no code and reverts once its code writes storage; pointer 53 and 0.0157 ETH at the block."
  claims: "7645fc4f48d77f014ead3ee19ad33e1081dc7503c6058dd5026ef177f169fe80"
related: []
---

## What happens

LineOfTransfers lines up payments and pays them one after another, by transfer, when any account calls makeTransfer. If the payee at the head has code that can't take the 2,300-gas stipend, the call reverts, the queue never moves on, and nobody behind that payee can be paid either.

## Evidence

- [makeTransfer](https://etherscan.io/address/0x1f313e1015d362a50a16a479f857637bbb36a353#code) is open to anyone; it pays the stored payee at the pointer with transfer and moves on only if that succeeds.
- [The contract](https://etherscan.io/address/0x1f313e1015d362a50a16a479f857637bbb36a353#code) holds 0.0157 ETH. One payment is waiting, 0.0115 ETH to 0xeab4c5e4, and such a call would pay it now.

## Reviewer notes

### Mechanism

Payments are stored with their payee and amount (line 60). makeTransfer pays entry transferPointer with transfer (line 38) and then raises the pointer; a refusal reverts the call. No function skips or removes an entry.

The payee can send the payout itself as long as its account's code takes a 2,300-gas transfer once warm.

The owner can add entries with addData and destroy the contract to itself with terminate; neither pays a queued entry out of turn.

At the block: balance 0.0157 ETH, 54 entries, pointer 53. The simulated payee is 0xeab4c5e4 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim outside the queue: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: justification reworded; the owner's addData and terminate noted; confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
