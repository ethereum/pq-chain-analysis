---
id: contract-af6de8bf-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then the game refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5#code
  proxy_of:
  copies: 2
  family: "0xe8a398616d38605a5ef71e12f34afbd74acaa3e64ab95df3891613c41d30df6f"
  upgradeable: "no"
  admin:
value:
  usd: 171
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their earnings before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: caller-with-code
  call: "0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5"
  data: "0x3ccfd60b"
  from: "0x79e441515faf54ba179d259f862dbac99e1c3944"
  override:
    "0x79e441515faf54ba179d259f862dbac99e1c3944":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5"
  data: "0x3ccfd60b"
  from: "0x79e441515faf54ba179d259f862dbac99e1c3944"
  is: "0x"
  says: "the fallback function called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x79e441515faf54ba179d259f862dbac99e1c3944"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x79e441515faf54ba179d259f862dbac99e1c3944"
  is: 2
  says: "the player's key has sent transactions"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' earnings and pays them to a player that calls it, but refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5#code) reads the caller's code size and reverts with "sorry humans only"; a player takes its earnings out by calling the contract itself.
- [This player](https://etherscan.io/address/0x79e441515faf54ba179d259f862dbac99e1c3944) can withdraw today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only". It has no withdraw() selector: any call it does not know, such as withdraw(), reaches its fallback function, which pays the caller's earnings. Called by a player without code, it succeeds; with code on that account it reverts with that reason. An account that adopts code under EIP-8298 keeps it for good, so its earnings stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: the fallback function called by a player (0x79e441515faf54ba179d259f862dbac99e1c3944), which has no code and has sent 2 transactions, succeeds, and a run on a local fork paid it 0.0199 ETH; with code on that account the same call reverts with "sorry humans only". The game has no getter that shows a player's balance. The same code runs at 2 addresses at the block: 0xaf6de8bfc2c7c21e729f6b37dbf8d774e39e81d5, 0x258a011b9f183cf035e3f05c43e2f2ef6939412c.
- Players: the accounts that called the game before, each tried on a local fork.
- Other ways out: every path of the runtime code was walked by another session (parithosh:01a25a43-beea, #5738). No function lets an owner take the balance. withdraw(address), 0x51cff8d9, lets anyone send a player's balance to the player's address, but it refuses once that address has code, so it is no way out either.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
