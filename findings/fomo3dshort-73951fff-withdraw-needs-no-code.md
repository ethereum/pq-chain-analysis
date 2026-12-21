---
id: fomo3dshort-73951fff-withdraw-needs-no-code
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
  address: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73951ffff896022c0d0073876ae52382ea413cc5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  source: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  file: "FoMo3Dshort.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  file: "FoMo3Dshort.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  file: "FoMo3Dshort.sol"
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
  source: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  file: "FoMo3Dshort.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  file: "FoMo3Dshort.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x73951ffff896022c0d0073876ae52382ea413cc5"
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
  call: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  data: "0x3ccfd60b"
  from: "0xfb95fe264b7f3bcd0d53d01091d6be4c6c6b8086"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xfb95fe264b7f3bcd0d53d01091d6be4c6c6b8086"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xfb95fe264b7f3bcd0d53d01091d6be4c6c6b8086"
  is: 15
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xfb95fe264b7f3bcd0d53d01091d6be4c6c6b8086"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x73951ffff896022c0d0073876ae52382ea413cc5"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 75000000000100
  - 0
  says: "player 7 has 0.000075 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: vaults
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1510
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1269
  has: admin.transfer(_com);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1271
  has: admin.transfer(_p3d.sub(_p3d / 2));
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-3
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1376
  has: if (!address(admin).call.value(_com)())
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-4
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1408
  has: admin.transfer(_p3d.sub(_potAmount));
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1130
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 1175
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0x21a9d24f49ba931c365dabd934bbf5312164056e'
  file: PlayerBook.sol
  lines:
  - 390
  - 394
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 129
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0x73951ffff896022c0d0073876ae52382ea413cc5'
  file: FoMo3Dshort.sol
  line: 135
  has: address private admin = msg.sender;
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
  claims: "8b74f39da06cb8459a6293cdf36118f5db5846d0d4ddf579f51ad61ebb5eaa69"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1..4) and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "c31086c74e8c0db6c52339b769c982f57087bf60b2de42b5fbe6bd6c38e8a990"
related: []
---

## What happens

FoMo3Dshort keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x73951ffff896022c0d0073876ae52382ea413cc5#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0xfb95fe264b7f3bcd0d53d01091d6be4c6c6b8086), holding 0.000075 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads the caller's code size (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1510 (lines 535 and 564). The game's other ETH sends pay fee addresses set when it was deployed (line 135; lines 1269, 1271, 1376 and 1408). The game writes a player's address when a new caller first plays (line 1175); only the PlayerBook at 0x21a9d24f49ba931c365dabd934bbf5312164056e may also send one (line 1130), and it gives an address only to a player id it has just created (PlayerBook lines 390-394). The book's address is a constant of the game's code (line 129), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 7 (0xfb95fe264b7f3bcd0d53d01091d6be4c6c6b8086), which has no code and has sent 15 transactions, it succeeds. Its vaults: 0.000075 ETH.

- The book's address is a constant of the game's code (line 129): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
