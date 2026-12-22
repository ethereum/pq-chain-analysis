---
id: fomo3dlong-ddd37e4c-withdraw-needs-no-code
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
  address: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 65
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
  source: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  file: "FoMo3Dlong.sol"
  line: 208
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  file: "FoMo3Dlong.sol"
  line: 209
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  file: "FoMo3Dlong.sol"
  lines:
  - 503
  - 505
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  file: "FoMo3Dlong.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  file: "FoMo3Dlong.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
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
  call: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  data: "0x3ccfd60b"
  from: "0xcaeca9e6380b7456323fa189030b3e3025f19bbb"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xcaeca9e6380b7456323fa189030b3e3025f19bbb"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xcaeca9e6380b7456323fa189030b3e3025f19bbb"
  is: 4
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xcaeca9e6380b7456323fa189030b3e3025f19bbb"
  is: 4
  says: "the address is player 4 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 0
  - 22902879972962984
  - 0
  says: "player 4 has 0.0229 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: vaults
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 1526
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 1402
  has: address(god).transfer(_com);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 1427
  has: address(god).transfer(_p3d);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 1130
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 1175
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0x99a1cac09c1c07037c3c7b821ce4ddc4a9fe564d'
  file: PlayerBook.sol
  lines:
  - 367
  - 371
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 134
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2'
  file: FoMo3Dlong.sol
  line: 133
  has: address constant private god = 0x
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw, the only payout of the vaults; every other ETH send and admin path the card names pays no player; node checks all pass"
  claims: "e5f762c3782a816b9e7b07a0a60d60766f5b44a5918f044d7f8ed66ec780c9aa"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1/2) and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "664f27ba934b0e60f93387612572bf4c582cdfb2dd82b2071e448e04f9691cd2"
related: []
---

## What happens

FoMo3Dlong keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xddd37e4c9f600f728ac6ecf5d95283cb91cabce2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 4](https://etherscan.io/address/0xcaeca9e6380b7456323fa189030b3e3025f19bbb), holding 0.0229 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads the caller's code size (lines 208-209) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1526 (lines 535 and 564). The game's other ETH sends pay fee addresses set when it was deployed (line 133; lines 1402 and 1427). The game writes a player's address when a new caller first plays (line 1175); only the PlayerBook at 0x99a1cac09c1c07037c3c7b821ce4ddc4a9fe564d may also send one (line 1130), and it gives an address only to a player id it has just created (PlayerBook lines 367-371). The book's address is a constant of the game's code (line 134), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 4 (0xcaeca9e6380b7456323fa189030b3e3025f19bbb), which has no code and has sent 4 transactions, it succeeds. Its vaults: 0.0229 ETH.

- The book's address is a constant of the game's code (line 134): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
