---
id: contract-8897c357-withdraw-needs-no-code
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
  address: "0x8897c357b479ad32d831a302b085306056b541cb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8897c357b479ad32d831a302b085306056b541cb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2330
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
  bytecode: "0x8897c357b479ad32d831a302b085306056b541cb"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x8897c357b479ad32d831a302b085306056b541cb"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-bytes
  bytecode: "0x8897c357b479ad32d831a302b085306056b541cb"
  has: "6384b64ccb"
  says: "the dispatcher pushes the selector 0x84b64ccb"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x8897c357b479ad32d831a302b085306056b541cb"
  data: "0x84b64ccb"
  from: "0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701"
  is: "0x"
  says: "function 0x84b64ccb called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: caller-given-code
  call: "0x8897c357b479ad32d831a302b085306056b541cb"
  data: "0x84b64ccb"
  from: "0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701"
  override:
    "0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701"
  is: 323
  says: "the user's key has sent transactions"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: 0x84b64ccb is the sole function paying the caller and is code-size gated; the fixed-address dev-fee router never touches a player's vault"
  claims: "85997378dd6eab81851c82040862ac6fe3143f116e0253d70bbdd7b8e228329e"
related: []
---

## What happens

This unverified game pays the caller in function 0x84b64ccb, which its players call to withdraw. function 0x84b64ccb refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8897c357b479ad32d831a302b085306056b541cb#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This user](https://etherscan.io/address/0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701) calls function 0x84b64ccb successfully today; with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. function 0x84b64ccb (0x84b64ccb) checks EXTCODESIZE of CALLER (33803b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: function 0x84b64ccb from 0xdedb6e68f554a6ef0bc3915fac756bcfa2beb701 (no code, 323 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only".

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: one fixed address (0xe5f876cc…63fe, not callable by "anyone") can route an internally tracked dev-fee counter to a fixed treasury address (0xa29b72b0…6cc17); it never reads or reduces a player's own vault, so it is not a second payout path. The only function that pays a player is 0x84b64ccb, gated by the caller's code size.
