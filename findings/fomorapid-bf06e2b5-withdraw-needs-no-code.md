---
id: fomorapid-bf06e2b5-withdraw-needs-no-code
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
  address: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  name: "FoMoRapid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c#code
  proxy_of:
  copies: 2
  family: "0x8a6a125d70e0cc4addd4da632135ad3f7b054abd630398d7eeccd0e951892bf2"
  upgradeable: "no"
  admin:
value:
  usd: 9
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
  source: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  file: "FoMoRapid.sol"
  line: 214
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  file: "FoMoRapid.sol"
  line: 215
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  file: "FoMoRapid.sol"
  lines:
  - 499
  - 501
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  file: "FoMoRapid.sol"
  line: 531
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  file: "FoMoRapid.sol"
  line: 560
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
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
  call: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  data: "0x3ccfd60b"
  from: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: 254
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 1786076519981266
  - 744198549992190
  - 0
  says: "player 1 has 0.0025 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 210
  has: tx.origin
  says: isHuman also requires the caller to be the transaction's sender
  for:
  - notes
- id: vaults
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1696
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1444
  has: admin.transfer(_p3d.add(_com));
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1563
  has: if (!address(admin).call.value(_com)())
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-3
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1577
  has: admin.transfer(_long);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-4
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1596
  has: admin.transfer(_p3d);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1274
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 1319
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0x56a4d4e31c09558f6a1619dfb857a482b3bb2fb6'
  file: PlayerBook.sol
  lines:
  - 355
  - 359
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 126
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c'
  file: FoMoRapid.sol
  line: 190
  has: admin = msg.sender;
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
  claims: "6a387939fddf29f4e5b942012a022fe634dc0372af90c05557cc94a4c00d5a9f"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1..4) and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "b4afa14db5a2301212acc418ff15e3529f5675dc1d252535649a2ae82d49a389"
related: []
---

## What happens

FoMoRapid keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xbf06e2b5b97e375f7c0b3d8c61b8337a9c7ea23c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6), holding 0.0025 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 499-501) carries isHuman, which requires the caller to be the transaction's sender (line 210), reads the caller's code size (lines 214-215) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1696 (lines 531 and 560). The game's other ETH sends pay fee addresses set when it was deployed (line 190; lines 1444, 1563, 1577 and 1596). The game writes a player's address when a new caller first plays (line 1319); only the PlayerBook at 0x56a4d4e31c09558f6a1619dfb857a482b3bb2fb6 may also send one (line 1274), and it gives an address only to a player id it has just created (PlayerBook lines 355-359). The book's address is a constant of the game's code (line 126), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6), which has no code and has sent 254 transactions, it succeeds. Its vaults: 0.0025 ETH.

- The book's address is a constant of the game's code (line 126): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
