---
id: snowstorm-da8d7ff0-withdraw-needs-no-code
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
  address: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  name: "SnowStorm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81#code
  proxy_of:
  copies: 3
  family: '0x9c650e075ce6059c015fe1d66c10c628d63eeb48dc10fb80b0d53ad62bd1688e'
  upgradeable: "no"
  admin:
value:
  usd: 50271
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
  source: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  file: "SnowStorm.sol"
  line: 218
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  file: "SnowStorm.sol"
  line: 219
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  file: "SnowStorm.sol"
  lines:
  - 505
  - 507
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  file: "SnowStorm.sol"
  line: 537
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  file: "SnowStorm.sol"
  line: 566
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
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
  call: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  data: "0x3ccfd60b"
  from: "0x84d89075a779fc6a5e79d083fae91c400e813ef7"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  data: "0x3ccfd60b"
  from: "0x84d89075a779fc6a5e79d083fae91c400e813ef7"
  override:
    "0x84d89075a779fc6a5e79d083fae91c400e813ef7":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x84d89075a779fc6a5e79d083fae91c400e813ef7"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x84d89075a779fc6a5e79d083fae91c400e813ef7"
  is: 804
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x84d89075a779fc6a5e79d083fae91c400e813ef7"
  is: 281
  says: "the address is player 281 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 281
  is:
  - 29131339448737979319
  - 53152829199996207
  - 0
  says: "player 281 has 29.1845 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  has: "f4fbef849bcf02ac4b305c2bc092fc270a14124c"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81"
  file: "SnowStorm.sol"
  line: 1132
  has: "require (msg.sender == address(PlayerBook)"
  says: "only the PlayerBook can set a player's address in the game"
  for:
  - notes
  - justification
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at 26,653,800: isHuman gates on extcodesize(msg.sender), not tx.origin. withdraw is the only vault payout; PlayerBook only assigns ids to new addresses. WETH reverts, player succeeds, same player given 1 byte of code reverts."
  claims: "fd8a1e70f0b6dc5e2925380b5b8715d6a6ba950142ba7478f4b4db162f488ee6"
related:
- snowstorm-b2b30d39-withdraw-needs-no-code
---

## What happens

SnowStorm is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xda8d7ff0d043848a689125e2c7ab87b16a0cbe81#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 281](https://etherscan.io/address/0x84d89075a779fc6a5e79d083fae91c400e813ef7#code), holding 29.1845 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 505-507) carries isHuman, which reads extcodesize of the caller (lines 218-219) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 537, 566). A player's address is set once when it first registers, by the PlayerBook at 0xf4FBEF849bcf02Ac4b305c2bc092FC270a14124C held as a constant in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 281 (0x84d89075a779fc6a5e79d083fae91c400e813ef7), which has no code and has sent 804 transactions, it succeeds. The player's vaults: 29.1845 ETH. Value read: $50,271.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the Snow token's holders (lines 1270, 1403) and the admin's fees (line 1374). The PlayerBook's verified source gives a new address a new id and never moves an id. Player 262 given one byte of code (a state override) is refused with "sorry humans only". The same code (keccak 0x9c650e07…) runs at 0xb2b30d39074c52a60283a26f238abff31fcb4217, its own card.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3653): the gate reads the caller's code, not tx.origin; listed the other ETH sends; copies 1 to 2 (0xb2b30d39 runs the same code); added the player-with-code check.
- 2026-12-24: copies 2 -> 3: every address with this exact code (#3670).
