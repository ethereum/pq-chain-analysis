---
id: contract-304b3c3b-withdraw-needs-no-code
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
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  is: 55329848463859563
  says: "the game holds 0.0553 ETH"
  for:
  - whose
- id: fee-account
  bytecode: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  has: "735e62ad58d850bf7f920e30384b7e96fdadb14de2"
  says: "the code pushes 0x5e62ad58d850bf7f920e30384b7e96fdadb14de2, an account it pays its fee shares to"
  for:
  - whose
- id: fee-account-id
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x5e62ad58d850bf7f920e30384b7e96fdadb14de2"
  is: 139
  says: "that fee account is player 139 of this game"
  for:
  - whose
- id: fee-account-vaults
  call: "0x304b3c3b5a741c2a640d5e04bcdc9382208e6f94"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 139
  is:
  - 0
  - 1355780211417115
  - 0
  says: "its vaults hold 0.0014 ETH"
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
  claims: "505f266b6f5bffbec8864aba368ba7e7a7a98dcb360008a81a934f45d73d8d47"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' earnings and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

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
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw pays a player's own earnings, to the player's own address. clearBalance(address) sends the whole balance for one account, and rollOut(address,uint256) pays out at most the current round's pot. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: the account the game pays its fee shares to, 0x5e62ad58d850bf7f920e30384b7e96fdadb14de2, is player 139; its vaults hold 0.0014 ETH, 2.5% of the 0.0553 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: #5901: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode: withdraw pays only the player's own earnings, and the other exits are the ones named here. `whose` users to mixed, by the operator's own share.
