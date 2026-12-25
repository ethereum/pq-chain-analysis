---
id: fomo3dunlimited-39ffccec-withdraw-needs-no-code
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
  address: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  name: "FoMo3DUnlimited"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x39ffccecc551f35f8dfcb52c8c01060919aed1ea#code
  proxy_of:
  copies: 2
  family: '0x686e8830663ff6cced2525936016ad9b00f766729c6053b5b1faf36565fbcf62'
  upgradeable: "no"
  admin:
value:
  usd: 2354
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
  source: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  file: "FoMo3DUnlimited.sol"
  line: 215
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  file: "FoMo3DUnlimited.sol"
  line: 216
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  file: "FoMo3DUnlimited.sol"
  lines:
  - 502
  - 504
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  file: "FoMo3DUnlimited.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  file: "FoMo3DUnlimited.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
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
  call: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  data: "0x3ccfd60b"
  from: "0xca392061b7d86b23e235526a6e86d6bfac77d9b9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  data: "0x3ccfd60b"
  from: "0xca392061b7d86b23e235526a6e86d6bfac77d9b9"
  override:
    "0xca392061b7d86b23e235526a6e86d6bfac77d9b9":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0xca392061b7d86b23e235526a6e86d6bfac77d9b9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xca392061b7d86b23e235526a6e86d6bfac77d9b9"
  is: 246
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xca392061b7d86b23e235526a6e86d6bfac77d9b9"
  is: 151
  says: "the address is player 151 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x39ffccecc551f35f8dfcb52c8c01060919aed1ea"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 151
  is:
  - 608546069582819205
  - 158639865599204
  - 0
  says: "player 151 has 0.6087 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at 26,653,800: isHuman gates on extcodesize(msg.sender), not tx.origin. withdraw is the only vault payout. WETH reverts, player succeeds, same player given 1 byte of code reverts."
  claims: "9d88803e13a9b0070951f4f8b72c10df938f96687a980b9a3f04e9055faeea4c"
related: []
---

## What happens

FoMo3DUnlimited is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x39ffccecc551f35f8dfcb52c8c01060919aed1ea#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 151](https://etherscan.io/address/0xca392061b7d86b23e235526a6e86d6bfac77d9b9), holding 0.6087 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 502-504) carries isHuman, which reads extcodesize of the caller (lines 215-216) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 534 and 563). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 151 (0xca392061b7d86b23e235526a6e86d6bfac77d9b9), which has no code and has sent 246 transactions, it succeeds. Its vaults: 0.6087 ETH. The same code runs at 2 addresses at the block: 0x39ffccecc551f35f8dfcb52c8c01060919aed1ea, 0x2b6dde72b505341df0aa98b98bb765c6daa0f031.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the admin's fees (lines 1268, 1371). The PlayerBook has no verified source; its runtime code has the same function selectors as the verified PlayerBook at 0x8727455a941d4f95e20a4c76ec3aef019fe73811. Player 151 given one byte of code (a state override) is refused with "sorry humans only".
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 166 players, 62 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3741): the gate reads the caller's code, not tx.origin; listed the other ETH sends; added the player-with-code check.
- 2026-12-24: copies list published (#3670).
