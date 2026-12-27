---
id: contract-c6369ef2-withdraw-needs-no-code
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
  address: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc6369ef2899122cea0436d8b19f81e3037741fd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10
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
  bytecode: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  has: "5b50803b8015"
  says: "the runtime code reads a code size and jumps on whether it is zero"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  data: "0x3ccfd60b"
  from: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  override:
    "0xfcaec29e70d57d769e35f62c3b1563470d1766b0":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  data: "0x3ccfd60b"
  from: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: 2
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - notes
- id: player-vaults
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 678157700000000
  says: "player 1 has 0.0007 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  is: 6608807999181196
  says: "the game holds 0.0066 ETH"
  for:
  - whose
- id: fee-account
  storage: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  slot: "0x2"
  is: "0x000000000000000000000000fcaec29e70d57d769e35f62c3b1563470d1766b0"
  says: "slot 2, the account the game pays its fee shares to, holds 0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  for:
  - whose
- id: fee-account-id
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xfcaec29e70d57d769e35f62c3b1563470d1766b0"
  is: 1
  says: "the fee account is player 1 of this game"
  for:
  - whose
- id: fee-account-vaults
  call: "0xc6369ef2899122cea0436d8b19f81e3037741fd6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 678157700000000
  says: "the fee account's vaults hold 0.0007 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and is the only payout of a player's vaults by the bytecode's ETH sends; whose is mixed from the operator's own vaults."
  claims: "c0ae03d737c56f0bed386341b11f4e5df9185e119029e37942a4c6c4fde79013"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xc6369ef2899122cea0436d8b19f81e3037741fd6#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 1](https://etherscan.io/address/0xfcaec29e70d57d769e35f62c3b1563470d1766b0) can withdraw its 0.0007 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads a code size into a test for zero (5b50803b8015) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 1 (0xfcaec29e70d57d769e35f62c3b1563470d1766b0), which has no code and has sent 2 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0007 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 7 players, 2 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. No function lets an owner take the balance.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share of new ETH or of a round's pot. registerAgent() splits only the ETH sent with it between two stored accounts. The code has no SELFDESTRUCT.
- Whose: the account the game pays its fee shares to, 0xfcaec29e70d57d769e35f62c3b1563470d1766b0, is player 1; its vaults hold 0.0007 ETH, 10.3% of the 0.0066 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults. `whose` users to mixed, by the fee account's own vaults.
