---
id: contract-b17e4b75-withdraw-needs-no-code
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
  address: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe399491e32423ac40c3f97db10c52a6feb1e47eb"
value:
  usd: 1081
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
  bytecode: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  data: "0x3ccfd60b"
  from: "0xfb483e49bb63e0b17c6b9810b5f701352591f811"
  is: "0x"
  says: "withdraw called by player 15, which has no code and holds a claim here, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  data: "0x3ccfd60b"
  from: "0xfb483e49bb63e0b17c6b9810b5f701352591f811"
  override:
    "0xfb483e49bb63e0b17c6b9810b5f701352591f811":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xfb483e49bb63e0b17c6b9810b5f701352591f811"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xfb483e49bb63e0b17c6b9810b5f701352591f811"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba"
  data: "0xde7874f3000000000000000000000000000000000000000000000000000000000000000f"
  is: "0x000000000000000000000000fb483e49bb63e0b17c6b9810b5f701352591f8110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"

  says: "player 15's record holds a 0.001 ETH claim field beside its address (the game's records, raw)"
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: withdraw is the game's only payout to a player; a holder's call succeeds and reverts with code on the same account, and its record backs the claim; the dev functions change settings only."
  claims: "c6b4a8dfc90f373d1f309a8c744bb2b4c1317582911fae1eecd450f3c5961e3e"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xb17e4b7565ebdb705fffd6404c4c8feda82fd0ba#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xfb483e49bb63e0b17c6b9810b5f701352591f811) holds a claim here and calls withdraw successfully today; with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from player 15 (0xfb483e49bb63e0b17c6b9810b5f701352591f811, no code, 6 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only". Its record reads a 0.001 ETH claim field.
- Other paths: the decompiled code gates the payout on the game being active and the caller having no code. The game's functions for a fixed operator ("only dev!": activate, setPlayerBook and a buy variant) change settings and records, not balances, and no other function sends ether to a caller. So no owner function pays a player out; what the game holds is its players' claims and the round's pot (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the checks now call withdraw from a player who holds a claim, and the game's records of what it owes were read.
