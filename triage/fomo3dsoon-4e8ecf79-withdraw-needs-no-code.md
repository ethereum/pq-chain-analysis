---
id: fomo3dsoon-4e8ecf79-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  name: "FoMo3DSoon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 121021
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
  source: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  file: "FoMo3DSoon.sol"
  line: 267
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  file: "FoMo3DSoon.sol"
  line: 268
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  file: "FoMo3DSoon.sol"
  lines:
  - 553
  - 555
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  file: "FoMo3DSoon.sol"
  line: 585
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  file: "FoMo3DSoon.sol"
  line: 614
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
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
  call: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  data: "0x3ccfd60b"
  from: "0x4c45cb1aa55168c32f96d7f809de0fbf771d761c"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x4c45cb1aa55168c32f96d7f809de0fbf771d761c"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x4c45cb1aa55168c32f96d7f809de0fbf771d761c"
  is: 16
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x4c45cb1aa55168c32f96d7f809de0fbf771d761c"
  is: 19878
  says: "the address is player 19878 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 19878
  is:
  - 0
  - 0
  - 3299875251211752607
  says: "player 19878 has 3.2999 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  has: "d60d353610d9a5ca478769d371b53cefaa7b6e4c"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8"
  file: "FoMo3DSoon.sol"
  line: 1328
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
reviews: []
related: []
---

## What happens

FoMo3DSoon is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 19878](https://etherscan.io/address/0x4c45cb1aa55168c32f96d7f809de0fbf771d761c#code), holding 3.2999 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 553-555) carries isHuman, which reads extcodesize of the caller (lines 267-268) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 585, 614). A player's address is set once when it first registers, by the PlayerBook at 0xD60d353610D9a5Ca478769D371b53CEfAA7B6E4c held as a constant in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 19878 (0x4c45cb1aa55168c32f96d7f809de0fbf771d761c), which has no code and has sent 16 transactions, it succeeds. The player's vaults: 3.2999 ETH. Value read: $121,021.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
