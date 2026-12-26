---
id: contract-e43440e8-stipend-locked-payout
format: 2
title: 'Investment contract pays investors only by sends its operator makes'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator pays, by unchecked send; a coded investor''s dividend is skipped, and it can''t withdraw in this mode.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe43440e84a0e476d3ae4e7dd5539b087734625f1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe43440e84a0e476d3ae4e7dd5539b087734625f1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 764
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an investor''s account free of code that can''t take 2,300 gas while payouts are pushed; none can claim then.'
evidence_level: bytecode
checks:
- id: fn-payout
  selector: '0xe43440e84a0e476d3ae4e7dd5539b087734625f1'
  fn: payout()
  says: 'the operator''s payout()'
  for: [what, evidence-1, justification]
- id: fn-d50030ad
  bytecode: '0xe43440e84a0e476d3ae4e7dd5539b087734625f1'
  has: '0x63d50030ad'
  says: 'the investors'' own withdrawal, for the other mode'
  for: [what, notes]
- id: real
  tx: '0xd408d482eaf1f3641ee1d96706df7973c5bf7273b9af517f4ef5ce8443bea8c3'
  to: '0xe43440e84a0e476d3ae4e7dd5539b087734625f1'
  ok: true
  says: 'the real payout, in block 6,330,980'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  data: '0x00000000'
  from: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  at: 6330979
  override:
    '0xa57b5360b003944e5e448933fb62db9595a409e5':
      code: '0x3415600657005b73f8d659e7c35e30353a29bce0080f4c07946cb74d31611fe0527f63bd1d4a00000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073e43440e84a0e476d3ae4e7dd5539b087734625f15af161200052611fe05173f8d659e7c35e30353a29bce0080f4c07946cb74d3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000049596d78086000'
  says: 'the operator''s payout pays a stored investor 0.0206 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  data: '0x00000000'
  from: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  at: 6330979
  override:
    '0xa57b5360b003944e5e448933fb62db9595a409e5':
      code: '0x3415600657005b73f8d659e7c35e30353a29bce0080f4c07946cb74d31611fe0527f63bd1d4a00000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073e43440e84a0e476d3ae4e7dd5539b087734625f15af161200052611fe05173f8d659e7c35e30353a29bce0080f4c07946cb74d3103612020526040612000f3'
    '0xf8d659e7c35e30353a29bce0080f4c07946cb74d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: pull-closed
  call: '0xe43440e84a0e476d3ae4e7dd5539b087734625f1'
  data: '0xd50030ad'
  from: '0xf8d659e7c35e30353a29bce0080f4c07946cb74d'
  reverts_with: 'pay mode does not the same'
  says: 'an investor can not withdraw by itself at the block'
  for: [what, justification, action, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe43440e84a0e476d3ae4e7dd5539b087734625f1']
  is: 509606300000000000
  says: 'the contract holds 0.5096 ETH'
  for: [evidence-2, whose, notes]
- id: fn-pullmode
  selector: '0xe43440e84a0e476d3ae4e7dd5539b087734625f1'
  fn: setPullPaymode()
  says: 'the code has setPullPaymode(), which switches to the investors'' own withdrawal'
  for: [notes]
- id: msg
  bytecode: '0xe43440e84a0e476d3ae4e7dd5539b087734625f1'
  has: '706179206d6f646520646f6573206e6f74207468652073616d65'
  says: 'the code holds Revolution''s revert text "pay mode does not the same"'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Revolution's functions and revert text checked here; payout is operator-only by unchecked send; an investor's own getMyDividends reverts in push mode"
  claims: "cdad43e2cfc40e61b80a92d367b0c44e780e2351c91763c67ef3bca6a8f525f0"
related: []
---

## What happens

Investors here are paid daily dividends. In its current mode only the operator's payout call sends them, with send, and investors can't withdraw. If an investor's account has code that can't take the 2,300-gas stipend, its dividend is skipped and stays in the contract.

## Evidence

- [payout](https://etherscan.io/address/0xe43440e84a0e476d3ae4e7dd5539b087734625f1#code) is for the operator's account alone; it pays each stored investor and goes on when a send fails.
- [The contract](https://etherscan.io/address/0xe43440e84a0e476d3ae4e7dd5539b087734625f1#code) holds 0.5096 ETH. The operator, 0xa57b5360, last paid investors in block 6,330,980.

## Reviewer notes

### Mechanism

The code has Revolution's functions (0x2e60cddf, whose source is verified), checked here: payout() is for accounts with the payout role in push mode, walks the investors and sends each its dividend and referral bonus with a CALL that carries the 2,300-gas stipend, ignoring the result; getMyDividends() works only in pull mode, and setPullPaymode(), for accounts with that role, switches to it. An investor's own call reverts at the block with "pay mode does not the same", so payouts are pushed.

At the block: balance 0.5096 ETH. The last payout was in block 6,330,980 (September 2018). Dormant: the operator has to run payout.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 6,330,980), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the investor can make: closed in push mode, as in Revolution.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
