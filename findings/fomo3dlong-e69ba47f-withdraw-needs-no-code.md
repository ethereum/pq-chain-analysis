---
id: fomo3dlong-e69ba47f-withdraw-needs-no-code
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
  address: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe69ba47f38ee8ab38696014c19b547a4aa955480#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 17306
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
  source: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  file: "FoMo3Dlong.sol"
  line: 215
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  file: "FoMo3Dlong.sol"
  line: 216
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  file: "FoMo3Dlong.sol"
  lines:
  - 485
  - 487
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  file: "FoMo3Dlong.sol"
  line: 517
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  file: "FoMo3Dlong.sol"
  line: 546
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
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
  call: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  data: "0x3ccfd60b"
  from: "0x99066dffb152a291d6c2eb9ed31e0be99f5d927d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x99066dffb152a291d6c2eb9ed31e0be99f5d927d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x99066dffb152a291d6c2eb9ed31e0be99f5d927d"
  is: 5
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x99066dffb152a291d6c2eb9ed31e0be99f5d927d"
  is: 125
  says: "the address is player 125 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 125
  is:
  - 0
  - 103413750343498760
  - 0
  says: "player 125 has 0.1034 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  has: "b4f9b38a2676f3db2630219126c917e793c29574"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0xe69ba47f38ee8ab38696014c19b547a4aa955480"
  file: "FoMo3Dlong.sol"
  line: 1111
  has: "require (msg.sender == address(PlayerBook)"
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
  - justification
- id: vaults
  source: '0xe69ba47f38ee8ab38696014c19b547a4aa955480'
  file: FoMo3Dlong.sol
  line: 1444
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: fee-1
  source: '0xe69ba47f38ee8ab38696014c19b547a4aa955480'
  file: FoMo3Dlong.sol
  line: 1235
  has: com.transfer(_com);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0xe69ba47f38ee8ab38696014c19b547a4aa955480'
  file: FoMo3Dlong.sol
  line: 1349
  has: com.transfer(_com);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0xe69ba47f38ee8ab38696014c19b547a4aa955480'
  file: FoMo3Dlong.sol
  line: 1156
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xb4f9b38a2676f3db2630219126c917e793c29574'
  file: PlayerBook.sol
  lines:
  - 362
  - 364
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6090606051116100b0577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073e69ba47f38ee8ab38696014c19b547a4aa9554805afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000290000000000000000000000000000000000000000000000001cd7e21b0b68ab5f'
  says: 'a loop over all 144 players: 41 are owed 2.0784 ETH together'
  for:
  - evidence-3
  - notes
- id: referral-lost
  source: '0xe69ba47f38ee8ab38696014c19b547a4aa955480'
  file: FoMo3Dlong.sol
  line: 1346
  has: _com.add(_aff);
  says: the sum is not stored, so an unreferred buy's 10% is neither paid nor recorded
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (lines 215-216) gates withdraw (485-487), the only payout of player vaults (517, 546); other sends go to the fixed com address (1235, 1349); node checks all pass"
  claims: "a7d51af5744bc349e0ccbdb642dc9cfcae6b592ddbbf5f9bb34c3472afd90b42"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read: the vaults claim 2.0784 of the 11.9626 ETH held."
  claims: "0b704d11cb42805a16d42835dcecb0473c707e9d145bc1beb20e140cbd2bdf78"
related: []
---

## What happens

FoMo3Dlong keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xe69ba47f38ee8ab38696014c19b547a4aa955480#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 125](https://etherscan.io/address/0x99066dffb152a291d6c2eb9ed31e0be99f5d927d#code), holding 0.1034 ETH, succeeds.
- The vaults of all players add up to 2.0784 of the 11.9626 ETH [held](https://etherscan.io/address/0xe69ba47f38ee8ab38696014c19b547a4aa955480); almost all the rest was never credited to anyone.

## Reviewer notes

### Mechanism

withdraw (lines 485-487) carries isHuman, which reads the caller's code size (lines 215-216) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1444 (lines 517 and 546). The game's other ETH sends pay fixed fee addresses (lines 1235 and 1349). The game writes a player's address when a new caller first plays (line 1156); the PlayerBook at 0xb4f9b38a2676f3db2630219126c917e793c29574 may also send one, and gives an address only to a player id it has just created (PlayerBook lines 362-364).

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 125 (0x99066dffb152a291d6c2eb9ed31e0be99f5d927d), which has no code and has sent 5 transactions, it succeeds. The player's vaults: 0.1034 ETH.
- The other 9.8842 ETH: nearly all the 10% referral part of each buy without a named referrer. Line 1346 drops the sum meant to send it to the team, so it's neither paid nor recorded, and nothing moves it.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
- 2026-12-23: #4849: every player read: the vaults claim 2.0784 of the 11.9626 ETH held.
