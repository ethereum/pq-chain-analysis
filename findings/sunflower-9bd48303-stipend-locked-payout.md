---
id: sunflower-9bd48303-stipend-locked-payout
format: 2
title: 'Sunflower pays its pool only by transfers inside another user''s deposit'
status: confirmed
severity: INFORMATIONAL
justification: 'The next depositor''s call pays the pool''s users by transfer; one coded user makes every new deposit revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9bd4830366e994e0e7d028fe9ae3644b76ff5972"
  name: "Sunflower"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9bd4830366e994e0e7d028fe9ae3644b76ff5972#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1301
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an account that sits in the pool list free of code that can''t take 2,300 gas until the pool is paid; none can claim it.'
evidence_level: source
checks:
- id: record
  source: '0x9bd4830366e994e0e7d028fe9ae3644b76ff5972'
  file: Sunflower.sol
  line: 343
  has: 'gambling_pool_address[gambling_pool_address_pos] = _addr;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x9bd4830366e994e0e7d028fe9ae3644b76ff5972'
  file: Sunflower.sol
  line: 314
  has: 'gambling_pool_address[j].transfer(_bonus);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x6026fd267ae4cc1c10bb9d9a6da181260438ca9504113fcc550a0a246a326a28'
  to: '0x9bd4830366e994e0e7d028fe9ae3644b76ff5972'
  ok: true
  says: 'the real payout, in block 10,887,543'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xfe57f55d23283b25fa221737374d376a099e4707'
  data: '0x00000000'
  from: '0xfe57f55d23283b25fa221737374d376a099e4707'
  at: 10887542
  override:
    '0xfe57f55d23283b25fa221737374d376a099e4707':
      code: '0x3415600657005b73b95b07f4e9f8a7a5053813ee5511056011dbd99031611fe0527ff340fa01000000000000000000000000634a7f6078fb9e3d1f3cf17fc28e5da2610000527f6b719fd700000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000006f05b59d3b20000739bd4830366e994e0e7d028fe9ae3644b76ff59725af161200052611fe05173b95b07f4e9f8a7a5053813ee5511056011dbd9903103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: 'a depositor''s call pays a user in the pool 0.05 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xfe57f55d23283b25fa221737374d376a099e4707'
  data: '0x00000000'
  from: '0xfe57f55d23283b25fa221737374d376a099e4707'
  at: 10887542
  override:
    '0xfe57f55d23283b25fa221737374d376a099e4707':
      code: '0x3415600657005b73b95b07f4e9f8a7a5053813ee5511056011dbd99031611fe0527ff340fa01000000000000000000000000634a7f6078fb9e3d1f3cf17fc28e5da2610000527f6b719fd700000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000006f05b59d3b20000739bd4830366e994e0e7d028fe9ae3644b76ff59725af161200052611fe05173b95b07f4e9f8a7a5053813ee5511056011dbd9903103612020526040612000f3'
    '0xb95b07f4e9f8a7a5053813ee5511056011dbd990':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: pool
  storage: '0x9bd4830366e994e0e7d028fe9ae3644b76ff5972'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000c0118eac2b68000'
  says: 'the pool holds 0.865 ETH'
  for: [evidence-2, whose, notes]
- id: period
  storage: '0x9bd4830366e994e0e7d028fe9ae3644b76ff5972'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000000000005f693b7f'
  says: 'the period began on 21 September 2020'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9bd4830366e994e0e7d028fe9ae3644b76ff5972']
  is: 868000000000000000
  says: 'the contract holds 0.868 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: next deposit pays the pool's users by transfer; push pays 0.05 ETH and coded user reverts the deposit; pool 0.865 ETH, period ended September 2020, 0.868 ETH held."
  claims: "74e031d359a9aa8e58082725fb4b6c2e7da95d971b1ac06775ca80caf6a10bab"
related: []
---

## What happens

Sunflower sets aside part of each deposit for a pool that goes to its latest depositors: once the period ends, the next deposit pays them with transfer. If one of them has an account with code that can't take the 2,300-gas stipend, every new deposit reverts and the pool stays.

## Evidence

- [deposit](https://etherscan.io/address/0x9bd4830366e994e0e7d028fe9ae3644b76ff5972#code) pays each user in the pool list with transfer inside the next depositor's transaction, so one refusal reverts the deposit.
- [The contract](https://etherscan.io/address/0x9bd4830366e994e0e7d028fe9ae3644b76ff5972#code) holds 0.868 ETH, 0.865 ETH of it in the pool, and its period ended in September 2020.

## Reviewer notes

### Mechanism

_gambling_pool_bonus stores depositors in gambling_pool_address (line 343). When the period has passed it splits gambling_pool among them, by transfer (line 314), and empties the list, all inside the deposit that comes next. A refusal reverts that deposit and every later one, since the list stays as it is. User payouts are separate: each user withdraws its own.

At the block: pool 0.865 ETH (slot 0), period start 1600732031, that is 21 September 2020 (slot 1), balance 0.868 ETH. The next deposit pays the pool; depositing is open to anyone. The replayed payout was in block 10,887,543.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 10,887,543), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the pool's users can make: none.
- Ruled out: an owner rescue: the operators can take only their counted fees.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
