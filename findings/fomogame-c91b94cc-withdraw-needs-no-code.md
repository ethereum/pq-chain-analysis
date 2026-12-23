---
id: fomogame-c91b94cc-withdraw-needs-no-code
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
  address: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  name: "FoMoGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc91b94cce1f5fae9c73ad182102ad8759a4919a8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18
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
  source: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  file: "FoMoGame.sol"
  line: 221
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  file: "FoMoGame.sol"
  line: 222
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  file: "FoMoGame.sol"
  lines:
  - 509
  - 511
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  file: "FoMoGame.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  file: "FoMoGame.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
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
  call: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  data: "0x3ccfd60b"
  from: "0x3c21550c76b9c0eb32cea5f7ea71d54f366961a1"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x3c21550c76b9c0eb32cea5f7ea71d54f366961a1"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x3c21550c76b9c0eb32cea5f7ea71d54f366961a1"
  is: 14
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3c21550c76b9c0eb32cea5f7ea71d54f366961a1"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc91b94cce1f5fae9c73ad182102ad8759a4919a8"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 1375731387173887
  - 0
  says: "player 1 has 0.0014 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 217
  has: tx.origin
  says: isHuman also requires the caller to be the transaction's sender
  for:
  - notes
- id: vaults
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1505
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1274
  has: team.transfer(_com);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1283
  has: team.transfer(_p3d);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-3
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1382
  has: team.transfer(_com);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-4
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1404
  has: team.transfer(_p3d);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1136
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 1181
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xb066135b92a122225bf786c38bc5d2284be7a27e'
  file: PlayerBook.sol
  lines:
  - 396
  - 400
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 132
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0xc91b94cce1f5fae9c73ad182102ad8759a4919a8'
  file: FoMoGame.sol
  line: 131
  has: address private team = 0x
  says: the game sets this fee address when it is deployed, and no function changes it
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw, the only payout of the vaults; other ETH sends go to fee addresses set once at deployment; node checks all pass"
  claims: "ab7e5c0eb9c4fcc88cd7295b5efb4da9b42fce49f0cb14a4e9dd72090080a5aa"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1..4) and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "f7a6100af65d5597c38956d1d2dbf399e6ce01491e954db208c82db1d1281db4"
related: []
---

## What happens

FoMoGame keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xc91b94cce1f5fae9c73ad182102ad8759a4919a8#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x3c21550c76b9c0eb32cea5f7ea71d54f366961a1), holding 0.0014 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 509-511) carries isHuman, which requires the caller to be the transaction's sender (line 217), reads the caller's code size (lines 221-222) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1505 (lines 541 and 570). The game's other ETH sends pay fee addresses set when it was deployed (line 131; lines 1274, 1283, 1382 and 1404). The game writes a player's address when a new caller first plays (line 1181); only the PlayerBook at 0xb066135b92a122225bf786c38bc5d2284be7a27e may also send one (line 1136), and it gives an address only to a player id it has just created (PlayerBook lines 396-400). The book's address is a constant of the game's code (line 132), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x3c21550c76b9c0eb32cea5f7ea71d54f366961a1), which has no code and has sent 14 transactions, it succeeds. Its vaults: 0.0014 ETH.

- The book's address is a constant of the game's code (line 132): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
