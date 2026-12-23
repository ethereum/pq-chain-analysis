---
id: contract-36639cbf-withdraw-needs-no-code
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
  address: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x36639cbffe05e0216effdd37c2d412a53fb1f7bf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1031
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
  bytecode: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  data: "0x3ccfd60b"
  from: "0xb4491145755d36f3965042ec14bb77703d71e61c"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  data: "0x3ccfd60b"
  from: "0xb4491145755d36f3965042ec14bb77703d71e61c"
  override:
    "0xb4491145755d36f3965042ec14bb77703d71e61c":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xb4491145755d36f3965042ec14bb77703d71e61c"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xb4491145755d36f3965042ec14bb77703d71e61c"
  is: 9
  says: "the user's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0x36639cbffe05e0216effdd37c2d412a53fb1f7bf"
  data: "0xde7874f30000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000b4491145755d36f3965042ec14bb77703d71e61c636f646569736c6177000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005c97b4a67568000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"

  says: "player 1's record holds claim fields beside its address and name (the game's records, raw)"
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the payout is gated on the caller's code, a holder's call succeeds and reverts with code on the same account, and its record backs the claim; the owner functions change settings only."
  claims: "1f3c0ab5550adbb9fa44ca3c659a2cfdadb79aa10e92d63d6a3472b153c5057d"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x36639cbffe05e0216effdd37c2d412a53fb1f7bf#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xb4491145755d36f3965042ec14bb77703d71e61c) holds a claim here and calls withdraw successfully today; with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0xb4491145755d36f3965042ec14bb77703d71e61c (no code, 9 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only". Its record in the game (player 1) holds claim fields beside its address and name.
- Other paths: the decompiled code gates the payout on the game being active and the caller having no code. The game's functions for a fixed operator (activate, setKeys, setTop, setPlayerBook, setPrice, all gated on one fixed address) change settings and records, not balances, and no other function sends ether to a caller. So no owner function pays a player out; what the game holds is its players' claims and the round's pot (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the game's record of what it owes this player and the owner functions were read.
