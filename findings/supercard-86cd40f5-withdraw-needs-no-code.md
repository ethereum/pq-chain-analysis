---
id: supercard-86cd40f5-withdraw-needs-no-code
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
  address: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  name: "SuperCard"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 17053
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
  source: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  file: "SuperCard.sol"
  line: 234
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  file: "SuperCard.sol"
  line: 235
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  file: "SuperCard.sol"
  lines:
  - 429
  - 431
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  file: "SuperCard.sol"
  line: 486
  has: "plyr_[_pID].addr.transfer(ethout);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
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
  call: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  data: "0x3ccfd60b"
  from: "0xc153d2d80db7dc15d8f31783a5f6e5a66aa22f7b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xc153d2d80db7dc15d8f31783a5f6e5a66aa22f7b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc153d2d80db7dc15d8f31783a5f6e5a66aa22f7b"
  is: 20
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc153d2d80db7dc15d8f31783a5f6e5a66aa22f7b"
  is: 70
  says: "the address is player 70 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 70
  is:
  - 462532514142228
  - 0
  - 0
  says: "player 70 has 0.0005 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  has: "bac825cdb506dcf917a7715a4bf3fa1b06abe3e4"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e"
  file: "SuperCard.sol"
  line: 1043
  has: "require (msg.sender == address(PlayerBook)"
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
  - justification
- id: vaults
  source: '0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e'
  file: SuperCard.sol
  line: 475
  has: ethout = ((plyr_[_pID].win).add(plyr_[_pID].aff)).add(usedGen);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: fee-1
  source: '0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e'
  file: SuperCard.sol
  line: 1176
  has: admin.transfer(_com);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e'
  file: SuperCard.sol
  line: 1303
  has: admin.transfer(_p3d);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e'
  file: SuperCard.sol
  line: 1090
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xbac825cdb506dcf917a7715a4bf3fa1b06abe3e4'
  file: PlayerBook.sol
  lines:
  - 403
  - 405
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (234-235) gates withdraw (429-431), which alone pays the player (486); other sends go to the fixed admin (1176, 1303); node: WETH reverts, player 70 passes"
  claims: "1e99d8c4be8d81460076d2e6cf6d83b6b2d443d04af88563340fdbe74cd8f8b6"
related: []
---

## What happens

SuperCard keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x86cd40f527bb402643f4b1ad13dcbff2b03c1c6e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 70](https://etherscan.io/address/0xc153d2d80db7dc15d8f31783a5f6e5a66aa22f7b#code), holding 0.0005 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 429-431) carries isHuman, which reads the caller's code size (lines 234-235) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 475 (line 486). The game's other ETH sends pay fixed fee addresses (lines 1176 and 1303). The game writes a player's address when a new caller first plays (line 1090); the PlayerBook at 0xbac825cdb506dcf917a7715a4bf3fa1b06abe3e4 may also send one, and gives an address only to a player id it has just created (PlayerBook lines 403-405).

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 70 (0xc153d2d80db7dc15d8f31783a5f6e5a66aa22f7b), which has no code and has sent 20 transactions, it succeeds. The player's vaults: 0.0005 ETH.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
