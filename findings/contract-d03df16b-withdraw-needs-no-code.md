---
id: contract-d03df16b-withdraw-needs-no-code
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
  address: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd03df16b06177acdaf48bffd363d760b47d6cd78#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 43
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  data: "0x3ccfd60b"
  from: "0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33"
  override:
    "0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  data: "0x3ccfd60b"
  from: "0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33"
  is: 18
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33"
  is: 4
  says: "the address is player 4 of this game"
  for:
  - notes
- id: player-vaults
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 0
  - 16242611991472400
  - 2406432500000000
  says: "player 4 has 0.0186 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  data: "0x3ccfd60b"
  from: "0x24e4b7b6bb591490be9df37b2f06124606c2487a"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 2, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x24e4b7b6bb591490be9df37b2f06124606c2487a"
  is: "delegation"
  says: "player 2's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x24e4b7b6bb591490be9df37b2f06124606c2487a"
  is: 2
  says: "the delegated address is player 2"
  for:
  - notes
- id: delegated-vaults
  call: "0xd03df16b06177acdaf48bffd363d760b47d6cd78"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 2
  is:
  - 0
  - 0
  - 7600000000000
  says: "player 2 has 0.0000076 ETH in its vaults"
  for:
  - evidence-3
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code, pays the caller's own vaults, and is the only payout of a player's vaults by the bytecode's ETH sends."
  claims: "297628154182befa47553a603b4ef7385ef22a7326657aae6057fc80d41371bc"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd03df16b06177acdaf48bffd363d760b47d6cd78#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- [Player 4](https://etherscan.io/address/0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33) can withdraw its 0.0186 ETH today; with code on its account the same call reverts with "sorry humans only".
- [Player 2](https://etherscan.io/address/0x24e4b7b6bb591490be9df37b2f06124606c2487a), whose account already holds an EIP-7702 delegation, is refused today with 0.0000076 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called by a player without code, withdraw succeeds; with code on that account it reverts with that reason. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 4 (0x0c4c5c30326cf1a59cc7b183c6868aeef01c1f33), which has no code and has sent 18 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0186 ETH. Player 2 (0x24e4b7b6bb591490be9df37b2f06124606c2487a) already holds an EIP-7702 delegation to 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0 and is refused today with 0.0000076 ETH in its vaults; 1 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 10 players, 3 with a balance.
- Other ways out: every path of the runtime code, and of the PlayerBook where the game trusts one, was walked by another session (parithosh:01a25a43-beea, #5738). withdraw is the only function that pays a player. No function lets an owner take the balance.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw alone pays a player's vaults, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share of new ETH or of a round's pot. The code has no SELFDESTRUCT.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: the open question, whether another function pays a player or moves the balance, is answered from the bytecode (#5738).
- 2026-12-27: #5876: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode again: withdraw is the only payout of a player's vaults.
