---
id: contract-47663541-withdraw-needs-no-code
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
  address: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x47663541167ece0b96d9e5c60f9e470b2a20f598#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 125202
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
  bytecode: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  data: "0x3ccfd60b"
  from: "0x7058d04ba956227a95f62d3179571f5ffffe2bbe"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x7058d04ba956227a95f62d3179571f5ffffe2bbe"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x7058d04ba956227a95f62d3179571f5ffffe2bbe"
  is: 3
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x7058d04ba956227a95f62d3179571f5ffffe2bbe"
  is: 793
  says: "the address is player 793 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 793
  is:
  - 0
  - 6966822139790205290
  - 0
  says: "player 793 has 6.9668 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
  - whose
- id: caller-7702-code
  call: "0x47663541167ece0b96d9e5c60f9e470b2a20f598"
  data: "0x3ccfd60b"
  from: "0x7058d04ba956227a95f62d3179571f5ffffe2bbe"
  override:
    "0x7058d04ba956227a95f62d3179571f5ffffe2bbe":
      code: "0xef0100aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check when the player's account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
  - action
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS2, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the gate reads EXTCODESIZE of CALLER and reverts \"sorry humans only\" (not tx.origin), withdraw is the only path to getPlayerVaults(793)'s 6.9668 ETH, it succeeds from the player's own address and reverts with a contract's code and with an EIP-7702 designator. No other finding is filed for this contract."
  claims: "db9ea3859319d10774b7dc255633b2f6e800da8d339e2d8c6754601ca215f6a8"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS2, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the gate reads EXTCODESIZE of CALLER and reverts \"sorry humans only\" (not tx.origin), withdraw is the only path to getPlayerVaults(793)'s 6.9668 ETH, it succeeds from the player's own address and reverts with a contract's code and with an EIP-7702 designator on that same account, which now also backs the action. No other finding is filed for this contract."
  claims: "c921643a7862fda30f2ba2a594ef7225abfa69ae4640e36c42defc2917b92b4d"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x47663541167ece0b96d9e5c60f9e470b2a20f598#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 793](https://etherscan.io/address/0x7058d04ba956227a95f62d3179571f5ffffe2bbe), holding 6.9668 ETH, succeeds.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 793 (0x7058d04ba956227a95f62d3179571f5ffffe2bbe), which has no code and has sent 3 transactions, it succeeds. Its vaults: 6.9668 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 1110 players, 1022 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader. Of the 36 selectors, every one resolves by hash to the standard FoMo3D public ABI (buy, name registration, winners, view getters) except `0xd635bb6d`, which is gated `require(msg.sender == 0x7ea018ca...)` and only updates the caller's own bookkeeping (no external call, no value), matching the stock PlayerBook callback. The decompiled source shows every external call besides withdraw's own payout going to that same fixed address at value 0 or msg.value, during registration and purchase, never to a player's vault or an owner. Added a state override giving player 793's account an EIP-7702 designator: the call reverts like the plain contract-code override already in the card.
