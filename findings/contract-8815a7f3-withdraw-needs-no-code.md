---
id: contract-8815a7f3-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a user moves its account to code; then function 0x84b64ccb, a payout to the caller, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8815a7f3840a5f25054e70c874aa1ecdb66068c6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 217
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell users to call function 0x84b64ccb before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-bytes
  bytecode: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  has: "6384b64ccb"
  says: "the dispatcher pushes the selector 0x84b64ccb"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  data: "0x84b64ccb"
  from: "0x537197d8e99f8a08a5a4838a1662301db7310865"
  is: "0x"
  says: "function 0x84b64ccb called by player 6, which has no code and holds a claim here, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  data: "0x84b64ccb"
  from: "0x537197d8e99f8a08a5a4838a1662301db7310865"
  override:
    "0x537197d8e99f8a08a5a4838a1662301db7310865":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x537197d8e99f8a08a5a4838a1662301db7310865"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x537197d8e99f8a08a5a4838a1662301db7310865"
  is: 94
  says: "the player's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0x8815a7f3840a5f25054e70c874aa1ecdb66068c6"
  data: "0xee0b5d8b000000000000000000000000537197d8e99f8a08a5a4838a1662301db7310865"
  is: "0x0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000482a1c7300080000000000000000000000000000000000000000000000000002c3c465ca58ec0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000482a1c730008000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"

  says: "player 6's record holds claim fields beside its player id (the game's records, raw)"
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the payout is gated on the caller's code; a registered player's call succeeds and reverts with code on the same account, and its record backs the claim; the operator functions change records only."
  claims: "ece7b8b364a500d6ee4f3c8e9af976f1711ec2c4ac1da9927cb13c39460940f9"
- who: "skylenet:T-01a28a8f-bfdb-70f6-81d3-423825400cd4, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the payout is gated on the caller having no code; a registered player holds a claim, its call succeeds and reverts with code on the same account, and the operator functions change records only."
  claims: "14f3834e03ff05f409590ec3db235fbbe9b971bcbfcc0cca58764107f6de1c7c"
related: []
---

## What happens

This unverified game pays the caller in function 0x84b64ccb, its withdrawal. function 0x84b64ccb refuses a caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8815a7f3840a5f25054e70c874aa1ecdb66068c6#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0x537197d8e99f8a08a5a4838a1662301db7310865) holds a claim here; it calls function 0x84b64ccb successfully today, and with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. function 0x84b64ccb (0x84b64ccb) checks EXTCODESIZE of CALLER (33803b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: function 0x84b64ccb from player 6 (0x537197d8e99f8a08a5a4838a1662301db7310865, no code, 94 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only". The game's record for the address holds claim fields beside its player id.
- Other paths: the decompiled code gates the payout on the game being active and the caller having no code. The game's functions for a fixed operator (activate) and a fixed player-book (player registration) change settings and records, not balances, and no other function sends ether to a caller. So no owner function pays a player out; what the game holds is its players' claims and the round's pot (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the checks now call the payout from a player who holds a claim, and the game's records of what it owes were read.
