---
id: fomo3dsoon-4e8ecf79-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, its only payout, refuses it.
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
action: Tell players to withdraw their vaults before their accounts take code.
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
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
  - justification
- id: vaults
  source: '0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8'
  file: FoMo3DSoon.sol
  line: 1763
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: fee-1
  source: '0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8'
  file: FoMo3DSoon.sol
  line: 1498
  has: if (!address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256("deposit()"))))
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8'
  file: FoMo3DSoon.sol
  line: 1630
  has: if (!address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256("deposit()"))))
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8'
  file: FoMo3DSoon.sol
  line: 1373
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xd60d353610d9a5ca478769d371b53cefaa7b6e4c'
  file: PlayerBook.sol
  lines:
  - 447
  - 449
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: delegated-code
  code: '0xba4b8fcacf85ab199061ff0cab75b33b72be3be3'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: this player's account holds an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: delegated-refused
  call: '0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8'
  data: '0x3ccfd60b'
  from: '0xba4b8fcacf85ab199061ff0cab75b33b72be3be3'
  reverts_with: sorry humans only
  says: withdraw from that account reverts at the code-size check
  for:
  - what
  - evidence-3
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (267-268) gates withdraw (553-555), the only payout of player vaults (585, 614); node: WETH and a 7702-delegated account revert, player 19878 succeeds"
  claims: "815f529621fb524e74ab8b12d2b1df3a0cbe44a2c689a667168cea5605c27ebf"
related: []
---

## What happens

FoMo3DSoon keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x4e8ecf79ade5e2c49b9e30d795517a81e0bf00b8#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 19878](https://etherscan.io/address/0x4c45cb1aa55168c32f96d7f809de0fbf771d761c#code), holding 3.2999 ETH, succeeds.
- [An account with an EIP-7702 delegation](https://etherscan.io/address/0xba4b8fcacf85ab199061ff0cab75b33b72be3be3) is refused by withdraw today.

## Reviewer notes

### Mechanism

withdraw (lines 553-555) carries isHuman, which reads the caller's code size (lines 267-268) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1763 (lines 585 and 614). The game's other ETH sends pay fixed fee addresses (lines 1498 and 1630). The game writes a player's address when a new caller first plays (line 1373); the PlayerBook at 0xd60d353610d9a5ca478769d371b53cefaa7b6e4c may also send one, and gives an address only to a player id it has just created (PlayerBook lines 447-449). Account 0xba4b8fcacf85ab199061ff0cab75b33b72be3be3 holds an EIP-7702 delegation, and withdraw from it reverts with "sorry humans only".

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 19878 (0x4c45cb1aa55168c32f96d7f809de0fbf771d761c), which has no code and has sent 16 transactions, it succeeds. The player's vaults: 3.2999 ETH.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
