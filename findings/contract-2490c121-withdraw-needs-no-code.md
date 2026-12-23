---
id: contract-2490c121-withdraw-needs-no-code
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
  address: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2490c1213d06ef480a39352a8e3dbf3775e5eadb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1205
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
  bytecode: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  has: "6e6f6e20736d61727420636f6e74726163742061646472657373206f6e6c79"
  says: "the runtime code carries the revert reason non smart contract address only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  data: "0x3ccfd60b"
  from: "0x6cc586c20bc380706e9e4134dc94b63bff4d0131"
  is: "0x"
  says: "withdraw called by player 1, which has no code and holds earnings here, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  data: "0x3ccfd60b"
  from: "0x6cc586c20bc380706e9e4134dc94b63bff4d0131"
  override:
    "0x6cc586c20bc380706e9e4134dc94b63bff4d0131":
      code: "0x00"
  reverts_with: "non smart contract address only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x6cc586c20bc380706e9e4134dc94b63bff4d0131"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x6cc586c20bc380706e9e4134dc94b63bff4d0131"
  is: 53
  says: "the player's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0x2490c1213d06ef480a39352a8e3dbf3775e5eadb"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args: [1]
  is: [0, 607635973919241996, 0]
  says: "player 1 holds 0.6076 ETH of withdrawable earnings here (the game's records)"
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: withdraw's branches are the game's only payout to a player; a holder's call succeeds and reverts with code on the same account, and the vault read backs the earnings."
  claims: "4a85d51786f8ac3585fd2e0b8b93fdb177da3136e4eb86a09abad023c6f95780"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2490c1213d06ef480a39352a8e3dbf3775e5eadb#code) reads the caller's code size and carries the revert reason "non smart contract address only".
- [This player](https://etherscan.io/address/0x6cc586c20bc380706e9e4134dc94b63bff4d0131) holds 0.6076 ETH of earnings here and calls withdraw successfully today; with code on the same account the call reverts with "non smart contract address only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "non smart contract address only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from player 1 (0x6cc586c20bc380706e9e4134dc94b63bff4d0131, no code, 53 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "non smart contract address only". Its vaults read 0.6076 ETH of earnings.
- Other paths: the decompiled code has one function per selector and withdraw's two payout branches are the only ether-out paths to a player. Name registration forwards its fee to the game's fixed companion address; buys credit shares and pay no caller. activate runs once for a fixed address and moves nothing; receivePlayerInfo accepts only the companion's calls. So no owner function pays a player out, and the held balance is players' earnings and the round's pot, never the operator's (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the checks now call withdraw from a player who holds earnings, and the game's records of what it owes were read.
