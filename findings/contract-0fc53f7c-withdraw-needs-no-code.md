---
id: contract-0fc53f7c-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307#code
  proxy_of:
  copies: 2
  family: '0x3c7d889cdf27dab97f8991c96bc7f4072bf2b455ab1c0a0cf9a777731888194c'
  upgradeable: "no"
  admin:
value:
  usd: 8933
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
  bytecode: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  data: "0x3ccfd60b"
  from: "0x36a1e87bdd8388b744f3acaba669d1b8fa61a612"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x36a1e87bdd8388b744f3acaba669d1b8fa61a612"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x36a1e87bdd8388b744f3acaba669d1b8fa61a612"
  is: 307
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x36a1e87bdd8388b744f3acaba669d1b8fa61a612"
  is: 304
  says: "the address is player 304 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 304
  is:
  - 0
  - 2682942060364365065
  - 0
  says: "player 304 has 2.6829 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  data: "0x3ccfd60b"
  from: "0xb327d112a560f832765a12c72451de40af3c2be2"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 311, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: "delegation"
  says: "player 311's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb327d112a560f832765a12c72451de40af3c2be2"
  is: 311
  says: "the delegated address is player 311"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 311
  is:
  - 0
  - 558294260208341
  - 0
  says: "player 311 has 0.0006 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the gate, revert reason and withdraw selector are in the code, a contract-caller reverts and player 304's vault pays out when called without code"
  claims: "de34e5ce74e323574ad1c22b4a70b514eb31b290ed4c9ef8009b1f4cdb3712e6"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 304](https://etherscan.io/address/0x36a1e87bdd8388b744f3acaba669d1b8fa61a612), holding 2.6829 ETH, succeeds.
- [Player 311](https://etherscan.io/address/0xb327d112a560f832765a12c72451de40af3c2be2), whose account already holds an EIP-7702 delegation, is refused today with 0.0006 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 304 (0x36a1e87bdd8388b744f3acaba669d1b8fa61a612), which has no code and has sent 307 transactions, it succeeds. Its vaults: 2.6829 ETH. Player 311 (0xb327d112a560f832765a12c72451de40af3c2be2) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0006 ETH in its vaults; 2 delegated players with a balance in all.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 321 players, 134 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: this contract is the standard FoMo3D Long template (buyXaddr, buyXid, buyXname, reLoadXaddr/Xid/Xname, potSwap, activate, withdraw), with no owner sweep and no second payout function; the only ether leaving the contract is the deposit forwarded at face value to an affiliate game in the buy/reload flow, and withdraw's own transfer to the caller. activate is admin-gated but only flips a round flag, no value movement.
- 2026-12-24: copies 1 -> 2: every address with this exact code (#3670).
