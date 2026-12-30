---
id: contract-6cce1f9f-withdraw-needs-no-code
format: 2
title: Users who move their account to code can never call withdraw here
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a user moves its account to code; then withdraw, a payout to the caller, refuses
  it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26653800
contract:
  address: '0x6cce1f9f2001ebbd3ede646d36513edd4ad37539'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x6cce1f9f2001ebbd3ede646d36513edd4ad37539#code
  proxy_of: null
  copies: 2
  family: '0xe9c479af661bdaf6e5cc02bef0c246582eada33c23937b6d03995f888eda70bc'
  upgradeable: 'no'
  admin: '0x1d5b85bc4fc7b0ad626ccedd49fb8950235c6a19'
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell users to call withdraw before they move their accounts to code; the code cannot change.
evidence_level: onchain
checks:
- id: gate
  bytecode: '0x6cce1f9f2001ebbd3ede646d36513edd4ad37539'
  has: 339150813b
  says: the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: '0x6cce1f9f2001ebbd3ede646d36513edd4ad37539'
  has: 736f7272792068756d616e73206f6e6c79
  says: the runtime code carries the revert reason sorry humans only
  for:
  - evidence-1
- id: payout-selector
  selector: '0x6cce1f9f2001ebbd3ede646d36513edd4ad37539'
  fn: withdraw()
  says: the contract has withdraw
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: '0x6cce1f9f2001ebbd3ede646d36513edd4ad37539'
  data: '0x3ccfd60b'
  from: '0x2fe8e10633eae71b503c60180c4190710a132237'
  is: 0x
  says: withdraw called by the user, which has no code, succeeds
  for:
  - whose
  - what
  - justification
- id: caller-given-code
  call: '0x6cce1f9f2001ebbd3ede646d36513edd4ad37539'
  data: '0x3ccfd60b'
  from: '0x2fe8e10633eae71b503c60180c4190710a132237'
  override:
    '0x2fe8e10633eae71b503c60180c4190710a132237':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call reverts at the code-size check once the same account has code (state override)
  for:
  - what
  - justification
  - action
- id: user-nonce
  nonce: '0x2fe8e10633eae71b503c60180c4190710a132237'
  is: 5838
  says: the user's key has sent transactions
  for:
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-7c9dbd81-withdraw-needs-no-code
---

## What happens

This unverified game pays the caller in withdraw. withdraw refuses callers that have code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x6cce1f9f2001ebbd3ede646d36513edd4ad37539#code) reads the caller's code size and carries the revert reason "sorry humans only".

## Reviewer notes

### Mechanism

The same code family as 0x7c9dbd81f867e0ab59b51cf710223f99791620a1 (the same code), whose reviewed card (contract-7c9dbd81-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check holder-claim and what rests on it (whose, evidence-2), because it gives FAIL: 0x000000000000000000000000000000000000000000000000002386f26fc1000000000000.
- Left out with those parts: check user-code.

### History

- 2026-12-24: first written by tools/copies.py from contract-7c9dbd81-withdraw-needs-no-code.
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
