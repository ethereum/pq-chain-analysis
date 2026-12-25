---
id: contract-4e2f21d1-withdraw-needs-no-code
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
  address: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90#code
  proxy_of:
  copies: 2
  family: '0x673697e90d072aa075dafc1fb79d65d5275c951c4b3a58e1c2b093350b4cd19f'
  upgradeable: "no"
  admin:
value:
  usd: 1836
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
  bytecode: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  fn: "withdraw()"
  says: "the contract has a withdraw() function"
  for:
  - what
  - evidence-1
- id: activated
  call: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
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
  call: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  data: "0x3ccfd60b"
  from: "0x86c825694c3e7bb1c7778fa3a0c4fc5e5deebedf"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x86c825694c3e7bb1c7778fa3a0c4fc5e5deebedf"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x86c825694c3e7bb1c7778fa3a0c4fc5e5deebedf"
  is: 239
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x86c825694c3e7bb1c7778fa3a0c4fc5e5deebedf"
  is: 22
  says: "the address is player 22 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 22
  is:
  - 0
  - 195373196313739928
  - 0
  says: "player 22 has 0.1954 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the gate, revert reason and withdraw selector are in the code, a contract-caller reverts and player 22's vault pays out when called without code"
  claims: "9918aa866374db20ff66c437b78bb77e692cdd11228b5f841895aa4777ca613b"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4e2f21d1fe4168e3ac10462d41b8364786b8cf90#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 22](https://etherscan.io/address/0x86c825694c3e7bb1c7778fa3a0c4fc5e5deebedf), holding 0.1954 ETH, succeeds.

## Reviewer notes

### Mechanism

The code is unverified. Its runtime code reads EXTCODESIZE of CALLER (33803b) and carries the revert reason "sorry humans only" and the withdraw() selector. Called from WETH, withdraw reverts with that reason; called from a player without code, it succeeds. The game answers getPlayerVaults, plyr_ and pIDxAddr_ as FoMo3D does. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 22 (0x86c825694c3e7bb1c7778fa3a0c4fc5e5deebedf), which has no code and has sent 239 transactions, it succeeds. Its vaults: 0.1954 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 83 players, 51 with a balance.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: the admin-gated setters (store_t/u/v) only change stored addresses, and the admin-gated Unresolved_982e3715 only makes value:0 external calls; neither moves ether. This is the standard FoMo3D Short template otherwise (buyXaddr, buyXid, buyXname, reLoadX*, withdraw, potSwap), with no owner sweep and no second payout function.
- 2026-12-24: copies 1 -> 2: every address with this exact code (#3670).
