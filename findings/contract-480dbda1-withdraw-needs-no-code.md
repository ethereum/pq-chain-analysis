---
id: contract-480dbda1-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x480dbda19ffa91d6586588d99ba029da06b3bbc0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc3599848886de45747da77226a7da241f56c05cf"
value:
  usd: 499
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their earnings before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: caller-with-code
  call: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  data: "0x3ccfd60b"
  from: "0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d"
  override:
    "0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  data: "0x3ccfd60b"
  from: "0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d"
  is: "0x00000000000000000000000000000000000000000000000000609010e4fec000"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d"
  is: 20
  says: "the player's key has sent transactions"
  for:
  - notes
- id: owner-takes-all
  call: "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  data: "0x43d726d6"
  from: "0xc3599848886de45747da77226a7da241f56c05cf"
  is: "0x"
  says: "close() succeeds for the owner; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x480dbda19ffa91d6586588d99ba029da06b3bbc0"
  is: 316350000000000000
  says: "the game holds 0.3164 ETH"
  for:
  - whose
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and pays only the player's own earnings; the bytecode's other ETH sends are the exits named; whose is mixed by the operator's own share."
  claims: "a631590ea01630174b83efdada26e81a46234705c894445c18caa1a9b0ba1697"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' earnings and pays them in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

## Evidence

- The [bytecode](https://etherscan.io/address/0x480dbda19ffa91d6586588d99ba029da06b3bbc0#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its earnings out.
- [This player](https://etherscan.io/address/0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d) can withdraw today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. An account that adopts code under EIP-8298 keeps it for good, so its earnings stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by a player (0x30507fdc55b267eeeca02b5df1b5ab18fd14c98d), which has no code and has sent 20 transactions, succeeds, and a run on a local fork paid it 0.0272 ETH; with code on that account the same call reverts with "sorry humans only". The game has no getter that shows a player's balance.
- Players: the accounts that called the game before, each tried on a local fork.
- Other ways out: every path of the runtime code was walked by another session (parithosh:01a25a43-beea, #5738). withdraw and withdrawComm pay the caller's own balance, and both refuse a caller with code. close(), a selfdestruct, lets the owner 0xc3599848886de45747da77226a7da241f56c05cf take the whole balance: it emptied the game on a local fork at the block. That gives a player no way out.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw pays a player's own earnings, to the player's own address. withdrawComm pays the caller's own commission and refuses a caller with code; close() selfdestructs to the owner. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: on a local fork at the block, the owner 0xc3599848886de45747da77226a7da241f56c05cf withdraws 0.0164 ETH, 5.2% of the 0.3164 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: #5901: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode: withdraw pays only the player's own earnings, and the other exits are the ones named here. `whose` users to mixed, by the operator's own share.
