---
id: contract-cbccc4c9-withdraw-needs-no-code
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
  address: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3ccb4bd1a9923d47b84037548141715befd3f9a4"
value:
  usd: 7740
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell users to call withdraw before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  has: "339150813b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  data: "0x3ccfd60b"
  from: "0xaa347052520313749f9bbba5e8e9e5f18c110d9d"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  data: "0x3ccfd60b"
  from: "0xaa347052520313749f9bbba5e8e9e5f18c110d9d"
  override:
    "0xaa347052520313749f9bbba5e8e9e5f18c110d9d":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xaa347052520313749f9bbba5e8e9e5f18c110d9d"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xaa347052520313749f9bbba5e8e9e5f18c110d9d"
  is: 622
  says: "the user's key has sent transactions"
  for:
  - notes
- id: user-balance-1
  call: "0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0"
  fn: "customerBalances(address)(uint256)"
  args:
  - "0xaa347052520313749f9bbba5e8e9e5f18c110d9d"
  is: 1800000000000000000
  says: "the user has 1.8 ETH to withdraw"
  for:
  - evidence-2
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

This unverified betting contract keeps each customer's balance and pays it in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcbccc4c9c8cb4da95c417a1209c7ec7d2316fbc0#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This user](https://etherscan.io/address/0xaa347052520313749f9bbba5e8e9e5f18c110d9d) calls withdraw successfully today; with code on the same account the call reverts with "sorry humans only". Its balance here is 1.8 ETH.

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (339150813b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0xaa347052520313749f9bbba5e8e9e5f18c110d9d (no code, 622 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only".

### Questions

- The decompiled drainEther lets the owner, while the contract is paused, send the whole balance to one fixed address (0xf127f017…dbcc); does the operator pay customers back from there? The code is otherwise unverified.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
