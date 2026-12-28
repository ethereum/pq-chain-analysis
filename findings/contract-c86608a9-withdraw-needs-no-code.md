---
id: contract-c86608a9-withdraw-needs-no-code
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
  address: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc86608a934c8f7552939c97092144b3d497d00e6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  data: "0x3ccfd60b"
  from: "0xacdcd2e9787e889305200900d6cf6c0548578630"
  override:
    "0xacdcd2e9787e889305200900d6cf6c0548578630":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  data: "0x3ccfd60b"
  from: "0xacdcd2e9787e889305200900d6cf6c0548578630"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xacdcd2e9787e889305200900d6cf6c0548578630"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xacdcd2e9787e889305200900d6cf6c0548578630"
  is: 110
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xacdcd2e9787e889305200900d6cf6c0548578630"
  is: 155
  says: "the address is player 155 of this game"
  for:
  - notes
- id: player-vaults
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 155
  is:
  - 1800000000000000
  - 0
  - 0
  says: "player 155 has 0.0018 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner-takes-all
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  data: "0xd94be9f900000000000000000000000000000000000000000000000000000000000003e8"
  from: "0xdb280b150dffc8b5b16053771255b5c566b8cb31"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "0xd94be9f9 succeeds for one account; on a local fork it emptied the game"
  for:
  - what
  - notes
- id: stranger-refused
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  data: "0xd94be9f900000000000000000000000000000000000000000000000000000000000003e8"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "only team just can checkJtStatus"
  says: "0xd94be9f9 refuses anyone else"
  for:
  - what
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xc86608a934c8f7552939c97092144b3d497d00e6"
  is: 2000000000000001
  says: "the game holds 0.002 ETH"
  for:
  - whose
- id: open-pot
  call: "0xc86608a934c8f7552939c97092144b3d497d00e6"
  data: "0x24c33d330000000000000000000000000000000000000000000000000000000000000005"
  is: "0x000000000000000000000000000000000000000000000000000000000000009b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000069ce31830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005bd33c4600000000000000000000000000000000000000000000004847b7925d28d55555000000000000000000000000000000000000000000000000002386f26fc1000000000000000000000000000000000000000000000000000000071afd498d0001000000000000000000000000000000000000000000000000000002ba7def300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000012"
  says: "round 5 is still open, its end time past, with a pot of 0.002 ETH"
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
  claims: "c5284b61014e8ba8c8dd4fac1bd0df9a3b61632067ad3d2b385f36ea4da86d7f"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change. One account can also take it all.

## Evidence

- The [bytecode](https://etherscan.io/address/0xc86608a934c8f7552939c97092144b3d497d00e6#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 155](https://etherscan.io/address/0xacdcd2e9787e889305200900d6cf6c0548578630) can withdraw its 0.0018 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 155 (0xacdcd2e9787e889305200900d6cf6c0548578630), which has no code and has sent 110 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0018 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 22 players, 11 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. 0xd94be9f9 lets 0xdb280b150dffc8b5b16053771255b5c566b8cb31 take the whole balance: it emptied the game on a local fork at the block, and refused a stranger. That gives a player no way out.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw pays a player's own earnings, to the player's own address. 0xd94be9f9 sends the amount it names to one fixed account. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: round 5 is open with its end time past and a pot of 0.002 ETH. On a local fork at the block, a withdraw ends it and pays the game's fixed fee accounts about 10% of the 0.002 ETH held. So mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: #5901: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode: withdraw pays only the player's own earnings, and the other exits are the ones named here. `whose` users to mixed, by the operator's own share.
