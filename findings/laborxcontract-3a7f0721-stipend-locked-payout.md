---
id: laborxcontract-3a7f0721-stipend-locked-payout
format: 2
title: 'LaborX pays freelancers in ETH only by transfers the customer sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the customer''s or the arbiter''s call pays the freelancer, by transfer; a coded one can''t be paid or claim.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3a7f072141d048154749fa73d03cd1085d3fc6df"
  name: "LaborXContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a7f072141d048154749fa73d03cd1085d3fc6df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6e03a5121ee73160e4faa03192d458de303cb29a"
value:
  usd: 1067
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let the freelancer claim; until then finish open ETH contracts before a freelancer''s account takes code.'
evidence_level: source
checks:
- id: record
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  line: 74
  has: 'address _freelancer,'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  line: 127
  has: 'payable(contracts[_contractId].freelancer).transfer(freelancerAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x62576548b3ae3d95e299c73342c626dda049e620367958cb836ce3579a73942b'
  to: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  ok: true
  says: 'the real payout, in block 26,589,157'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x4e1da2e82087c0293071f5e2b2d6dbb91083c4c1'
  data: '0x00000000'
  from: '0x4e1da2e82087c0293071f5e2b2d6dbb91083c4c1'
  at: 26589156
  override:
    '0x4e1da2e82087c0293071f5e2b2d6dbb91083c4c1':
      code: '0x36600557005b736a8d8df8573bc4b03a797c47078f54bd5b206e2231611fe0527f9e9d66858d18dacb95bb729432771e67bc263fa291f50c20fbba9b6b23c89ff3610000527f1c3c70d400000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040526000600061004460007f0000000000000000000000000000000000000000000000000000000000000000733a7f072141d048154749fa73d03cd1085d3fc6df5af161200052611fe051736a8d8df8573bc4b03a797c47078f54bd5b206e223103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000006e97d7ac246000'
  says: 'the customer''s payToFreelancer pays the stored freelancer 0.0311 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x4e1da2e82087c0293071f5e2b2d6dbb91083c4c1'
  data: '0x00000000'
  from: '0x4e1da2e82087c0293071f5e2b2d6dbb91083c4c1'
  at: 26589156
  override:
    '0x4e1da2e82087c0293071f5e2b2d6dbb91083c4c1':
      code: '0x36600557005b736a8d8df8573bc4b03a797c47078f54bd5b206e2231611fe0527f9e9d66858d18dacb95bb729432771e67bc263fa291f50c20fbba9b6b23c89ff3610000527f1c3c70d400000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040526000600061004460007f0000000000000000000000000000000000000000000000000000000000000000733a7f072141d048154749fa73d03cd1085d3fc6df5af161200052611fe051736a8d8df8573bc4b03a797c47078f54bd5b206e223103612020526040612000f3'
    '0x6a8d8df8573bc4b03a797c47078f54bd5b206e22':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x6a8d8df8573bc4b03a797c47078f54bd5b206e22'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3a7f072141d048154749fa73d03cd1085d3fc6df']
  is: 0
  says: 'the contract holds 0 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payToFreelancer (customer) and distributionForPartials (arbiter) pay by transfer (127, 218-221); the freelancer's own functions refund the customer"
  claims: "e8826b2cabc69cca842359e06d9792a7c9073c54c55441d6b7fb3897692bf0a1"
related: []
---

## What happens

LaborX holds a customer's payment until the job is done. For jobs paid in ETH, the customer's or the arbiter's call then sends it to the freelancer with transfer. If the freelancer's account has code that can't take the 2,300-gas stipend, the call reverts, and the freelancer can't claim it.

## Evidence

- [payToFreelancer](https://etherscan.io/address/0x3a7f072141d048154749fa73d03cd1085d3fc6df#code) is for the customer alone; it unwraps the held WETH and pays the stored freelancer with transfer.
- [A customer](https://etherscan.io/address/0x3a7f072141d048154749fa73d03cd1085d3fc6df#code) last paid a freelancer in ETH this way in block 26,589,157, 0.0311 ETH. The contract holds ETH payments as WETH until then.

## Reviewer notes

### Mechanism

createContract stores the freelancer and wraps an ETH payment into WETH. payToFreelancer, only for the customer, unwraps it and pays contracts[id].freelancer with transfer (line 127). distributionForPartials, only for the arbiter, pays both sides the same way in one call, so a coded freelancer or customer blocks the other's share too. A refusal reverts and leaves the job open.

The freelancer's own functions only return the payment to the customer. The customer can take it back with a freelancer's signature or after the deadline. Jobs paid in other tokens are not affected. The contract also has a card for its signed refund path.

At the block: balance 0 ETH; the replayed payout was in block 26,589,157.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 26,589,157), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the freelancer can make: none; its functions only refund the customer.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
