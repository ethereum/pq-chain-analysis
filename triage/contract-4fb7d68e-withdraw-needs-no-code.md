---
id: contract-4fb7d68e-withdraw-needs-no-code
format: 2
title: "Users who move their account to code can never call withdraw here"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a user moves its account to code; then withdraw, a payout to the caller, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4fb7d68e0116f35ade131b6535b2db1027bf7650#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 122222
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell users to call withdraw before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  has: "61646472206572726f72"
  says: "the runtime code carries the revert reason addr error"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0x3ccfd60b"
  from: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0x3ccfd60b"
  from: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  override:
    "0x3c2eef3071895125fda093933bd09f337ac2afe5":
      code: "0x00"
  reverts_with: "addr error"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  is: 65
  says: "the user's key has sent transactions"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified game pays players their winnings in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4fb7d68e0116f35ade131b6535b2db1027bf7650#code) reads the caller's code size and carries the revert reason "addr error".
- [This user](https://etherscan.io/address/0x3c2eef3071895125fda093933bd09f337ac2afe5) calls withdraw successfully today; with code on the same account the call reverts with "addr error".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "addr error" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0x3c2eef3071895125fda093933bd09f337ac2afe5 (no code, 65 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "addr error".

### Questions

- The code is unverified: which users hold a balance here, and does any other path, such as an owner function, pay it out?

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
