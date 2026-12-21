---
id: fomojp-cb47c89c-withdraw-needs-no-code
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
  address: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  name: "FoMoJP"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9e8aac4cdc9af1f0f998396fa2d570c53754cbb0"
value:
  usd: 105313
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
  source: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  file: "FoMoJP.sol"
  line: 478
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  file: "FoMoJP.sol"
  line: 479
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  file: "FoMoJP.sol"
  lines:
  - 761
  - 763
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  file: "FoMoJP.sol"
  line: 793
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  file: "FoMoJP.sol"
  line: 822
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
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
  call: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  data: "0x3ccfd60b"
  from: "0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  data: "0x3ccfd60b"
  from: "0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e"
  override:
    "0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e"
  is: 31
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e"
  is: 1279
  says: "the address is player 1279 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1279
  is:
  - 101378063950789
  - 22859626455373767300
  - 0
  says: "player 1279 has 22.8597 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  has: "24a0e6bd446cf4c76c5f456f7754055d75c45ecf"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1"
  file: "FoMoJP.sol"
  line: 1375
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
  claims: "0f9cd4d483b4c914623b72cd26998b20ff126e45657671dc0741e6c416115d74"
related: []
---

## What happens

FoMoJP is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xcb47c89cb17c10b719fc5ed9665bae157cac2cb1#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1279](https://etherscan.io/address/0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e#code), holding 22.8597 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 761-763) carries isHuman, which reads extcodesize of the caller (lines 478-479) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 793, 822). A player's address is set once when it first registers, by the PlayerBook at 0x24a0e6BD446CF4c76C5f456f7754055d75c45ecF held as a constant in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1279 (0x30b96ffcf5f97c85278d6dd1b1f3cf57fae6480e), which has no code and has sent 31 transactions, it succeeds. The player's vaults: 22.8597 ETH. Value read: $105,313.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the owner's fees (lines 1514, 1623). The PlayerBook's verified source gives a new address a new id and never moves an id. Player 1279 given one byte of code (a state override) is refused with "sorry humans only".

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3653): the gate reads the caller's code, not tx.origin; listed the other ETH sends; added the player-with-code check.
