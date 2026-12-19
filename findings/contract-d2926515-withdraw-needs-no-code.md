---
id: contract-d2926515-withdraw-needs-no-code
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
  address: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd2926515a0e7a6d45fb859199878b4cf9b506f68#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 298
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
  bytecode: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  has: "61646472206572726f72"
  says: "the runtime code carries the revert reason addr error"
  for:
  - evidence-1
- id: payout-selector
  selector: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  data: "0x3ccfd60b"
  from: "0xbb3d9e8ae7948f818731eabc545462ea31cc3c78"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  data: "0x3ccfd60b"
  from: "0xbb3d9e8ae7948f818731eabc545462ea31cc3c78"
  override:
    "0xbb3d9e8ae7948f818731eabc545462ea31cc3c78":
      code: "0x00"
  reverts_with: "addr error"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xbb3d9e8ae7948f818731eabc545462ea31cc3c78"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xbb3d9e8ae7948f818731eabc545462ea31cc3c78"
  is: 819
  says: "the user's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0xd2926515a0e7a6d45fb859199878b4cf9b506f68"
  data: "0xee0b5d8b000000000000000000000000bb3d9e8ae7948f818731eabc545462ea31cc3c78"
  is: "0x00000000000000000000000000000000000000000000000000000000000000136f7a6f6e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"

  says: "the player's record holds claim fields beside its address (the game's records, raw)"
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the payout is gated on the caller's code; a holder's call succeeds and reverts with code on the same account, and its record backs the claim; the manager functions change settings only."
  claims: "5dd5a0720a455fcf4ea9f1f34c7c90d0e13de9e3b47a4863d862dd873d69f1df"
related: []
---

## What happens

This unverified game pays players their winnings in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd2926515a0e7a6d45fb859199878b4cf9b506f68#code) reads the caller's code size and carries the revert reason "addr error".
- [This player](https://etherscan.io/address/0xbb3d9e8ae7948f818731eabc545462ea31cc3c78) holds a claim here and calls withdraw successfully today; with code on the same account the call reverts with "addr error".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "addr error" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0xbb3d9e8ae7948f818731eabc545462ea31cc3c78 (no code, 819 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "addr error". Its record in the game holds claim fields beside its address.
- Other paths: the decompiled code gates the payout on the game being active and the caller having no code. The manager (one fixed address) gates activate and one other function; buyStone and the buy variants are code-gated too, and no other function sends ether to a caller. So no owner function pays a player out; what the game holds is its players' claims and the round's pot (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the game's record of what it owes this player and the manager's functions were read.
