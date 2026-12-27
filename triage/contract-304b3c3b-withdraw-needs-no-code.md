---
id: contract-304b3c3b-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 87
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
  bytecode: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  has: "5b50803b8015"
  says: "the runtime code reads a code size and jumps on whether it is zero"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  data: "0x3ccfd60b"
  from: "0xaddebb08164d5ca36d7504017f937d712447d318"
  override:
    "0xaddebb08164d5ca36d7504017f937d712447d318":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  data: "0x3ccfd60b"
  from: "0xaddebb08164d5ca36d7504017f937d712447d318"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xaddebb08164d5ca36d7504017f937d712447d318"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xaddebb08164d5ca36d7504017f937d712447d318"
  is: 21
  says: "the player's key has sent transactions"
  for:
  - notes
- id: owner-takes-all
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  data: "0x32ba65aa000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe003d8a487ef29668d034f73f3155e78247b89cb"
  is: "0x"
  says: "clearBalance(address) succeeds for one account; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: stranger-refused
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  data: "0x32ba65aa000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts: true
  says: "clearBalance(address) refuses anyone else"
  for:
  - what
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

This unverified FoMo3D-style game keeps players' earnings and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

## Evidence

- The [bytecode](https://etherscan.io/address/0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its earnings out.
- [This player](https://etherscan.io/address/0xaddebb08164d5ca36d7504017f937d712447d318) can withdraw today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads a code size into a test for zero (5b50803b8015) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. An account that adopts code under EIP-8298 keeps it for good, so its earnings stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by a player (0xaddebb08164d5ca36d7504017f937d712447d318), which has no code and has sent 21 transactions, succeeds, and a run on a local fork paid it 0.0306 ETH; with code on that account the same call reverts with "sorry humans only". getPlayerVaults(id) shows 1.4684 ETH for it, far more than withdraw pays: the vaults of all players add up to more than the game holds, and withdraw fails for the other three richest players.
- Players: the four with the largest vaults, each tried on a local fork.
- Other ways out: every path of the runtime code and of its PlayerBook was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. clearBalance(address) lets 0xe003d8a487ef29668d034f73f3155e78247b89cb send the whole balance to any address: it emptied the game on a local fork at the block, and refused a stranger. rollOut(address,uint256) lets another account pay out at most the current round's pot. Neither gives a player a way out.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
