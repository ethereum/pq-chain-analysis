---
id: contract-5654c8a8-withdraw-needs-no-code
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
  address: "0x5654c8a885197212c93827fb40001551cdd0a087"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5654c8a885197212c93827fb40001551cdd0a087#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 585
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
  bytecode: "0x5654c8a885197212c93827fb40001551cdd0a087"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x5654c8a885197212c93827fb40001551cdd0a087"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x5654c8a885197212c93827fb40001551cdd0a087"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x5654c8a885197212c93827fb40001551cdd0a087"
  data: "0x3ccfd60b"
  from: "0xe49c2de4e3a7538101e8681f3387d3a58cacc451"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x5654c8a885197212c93827fb40001551cdd0a087"
  data: "0x3ccfd60b"
  from: "0xe49c2de4e3a7538101e8681f3387d3a58cacc451"
  override:
    "0xe49c2de4e3a7538101e8681f3387d3a58cacc451":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xe49c2de4e3a7538101e8681f3387d3a58cacc451"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xe49c2de4e3a7538101e8681f3387d3a58cacc451"
  is: 105
  says: "the user's key has sent transactions"
  for:
  - notes
- id: delegated-refused
  call: "0x5654c8a885197212c93827fb40001551cdd0a087"
  data: "0x3ccfd60b"
  from: "0x03d26015bcaa3feefb3d450ae9d4fd57e17abfc0"
  reverts_with: "sorry humans only"
  says: "withdraw by an account that already holds an EIP-7702 delegation reverts today"
  for:
  - evidence-2
  - notes
- id: delegated-code
  code: "0x03d26015bcaa3feefb3d450ae9d4fd57e17abfc0"
  is: "delegation"
  says: "that account holds an EIP-7702 delegation"
  for:
  - evidence-2
  - notes
- id: delegated-without-code
  call: "0x5654c8a885197212c93827fb40001551cdd0a087"
  data: "0x3ccfd60b"
  from: "0x03d26015bcaa3feefb3d450ae9d4fd57e17abfc0"
  override:
    "0x03d26015bcaa3feefb3d450ae9d4fd57e17abfc0":
      code: "0x"
  is: "0x"
  says: "the same withdraw succeeds once the delegation is removed (state override)"
  for:
  - notes
- id: holder-claim
  call: "0x5654c8a885197212c93827fb40001551cdd0a087"
  data: "0xee0b5d8b000000000000000000000000e49c2de4e3a7538101e8681f3387d3a58cacc451"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa517a1efd86ea2700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000076c109ff133e8f9c"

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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: withdraw and the second claim function are gated on the caller's code (and tx.origin); a holder's call succeeds and reverts with code on the same account; the delegated account shows the refusal live."
  claims: "bf87f70810dae6814b6d7fad207508c0c003a950bfc1f37a3d189b4715ff7166"
related: []
---

## What happens

This unverified FoMo3D-style game pays players in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x5654c8a885197212c93827fb40001551cdd0a087#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xe49c2de4e3a7538101e8681f3387d3a58cacc451) holds a claim here and calls withdraw successfully today; with code on the same account the call reverts with "sorry humans only". A delegated account is refused today.

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0xe49c2de4e3a7538101e8681f3387d3a58cacc451 (no code, 105 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only". Its record in the game holds claim fields beside its address. 0x03d26015bcaa3feefb3d450ae9d4fd57e17abfc0 holds an EIP-7702 delegation; its withdraw reverts with the same reason today.
- Other paths: the decompiled code gates withdraw and the second claim function on the game being active, the caller having no code and `tx.origin == msg.sender`; an account acting through a relay is refused as well, so the code-size gate decides it either way. The deployer's activate changes no balance, buys pay no caller, and one fee path sends to a fixed address in the code. So no owner function pays a player out; what the game holds is its players' claims and the round's pot (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the game's record of what it owes this player and the owner functions were read.
