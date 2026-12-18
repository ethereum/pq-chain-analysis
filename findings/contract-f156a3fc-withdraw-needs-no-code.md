---
id: contract-f156a3fc-withdraw-needs-no-code
format: 2
title: "Users who move their account to code can never call withdraw here"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a user moves its account to code; then withdraw, a payout to the caller, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 284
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
  bytecode: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  data: "0x3ccfd60b"
  from: "0x1b763804cf9c629288829ece3fc5d8f6e1425f0b"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  data: "0x3ccfd60b"
  from: "0x1b763804cf9c629288829ece3fc5d8f6e1425f0b"
  override:
    "0x1b763804cf9c629288829ece3fc5d8f6e1425f0b":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x1b763804cf9c629288829ece3fc5d8f6e1425f0b"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x1b763804cf9c629288829ece3fc5d8f6e1425f0b"
  is: 13
  says: "the user's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b763804cf9c629288829ece3fc5d8f6e1425f0b"]
  is: 100000000
  says: "the game credits this user a balance of 100000000 units"
  for:
  - whose
  - evidence-2
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28a8f-bfdb-70f6-81d3-423825400cd4, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the code's single ether-out is withDraw's payout behind the code-size check, and the calls show it refuse code and pay a no-code account with a credited balance."
  claims: "688cd0655ea545f10e700cbc450a5baa0d8fafe87b6ef18a921dba55d2417906"
related: []
---

## What happens

This unverified game pays the caller in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf156a3fcf1f1bb4d962bf1a1781649e920743d1c#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This user](https://etherscan.io/address/0x1b763804cf9c629288829ece3fc5d8f6e1425f0b) holds a credited balance here and calls withdraw successfully today; with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0x1b763804cf9c629288829ece3fc5d8f6e1425f0b (no code, 13 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only". Its credited balance reads 100000000 units.
- Other paths: the decompiled code's single ether-out instruction is withdraw's payout to the caller, behind the code-size check. Deposits credit balances; the token-style transfer moves credits between accounts and refuses a recipient with code. No owner or sweep function exists in the decompiled selector set. What the contract holds is its users' credited balances (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the credited balance behind the successful withdraw was read.
