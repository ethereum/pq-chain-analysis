---
id: fomo3dlong-5d0d7678-withdraw-needs-no-code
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
  address: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7770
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
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 677
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 678
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  lines:
  - 977
  - 979
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 1009
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 1038
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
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
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  data: "0x3ccfd60b"
  from: "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: 147
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: 100
  says: "the address is player 100 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 100
  is:
  - 0
  - 119898287650247897
  - 0
  says: "player 100 has 0.1199 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  has: "19db4339c0ad1be41fe497795ff2c5263962a573"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 1604
  has: "require (msg.sender == address(PlayerBook)"
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
  - justification
- id: vaults
  source: '0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2'
  file: FoMo3Dlong.sol
  line: 1996
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: fee-1
  source: '0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2'
  file: FoMo3Dlong.sol
  line: 1743
  has: teamWallet.transfer(_com);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2'
  file: FoMo3Dlong.sol
  line: 1860
  has: teamWallet.transfer(_com);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2'
  file: FoMo3Dlong.sol
  line: 1649
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0x19db4339c0ad1be41fe497795ff2c5263962a573'
  file: PlayerBook.sol
  lines:
  - 965
  - 967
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (lines 677-678) gates withdraw (977-979), its only payout of player vaults (1009, 1038); node: WETH caller reverts, player 100 succeeds; no admin or PlayerBook reassigns an address"
  claims: "dad870326da57b7964493803550a323923b1b72e2de0ae9f04930d46c26f2c15"
related: []
---

## What happens

FoMo3Dlong keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 100](https://etherscan.io/address/0x136a93725c13e6c99c95a73454e34221a49b40fc#code), holding 0.1199 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 977-979) carries isHuman, which reads the caller's code size (lines 677-678) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1996 (lines 1009 and 1038). The game's other ETH sends pay fixed fee addresses (lines 1743 and 1860). The game writes a player's address when a new caller first plays (line 1649); the PlayerBook at 0x19db4339c0ad1be41fe497795ff2c5263962a573 may also send one, and gives an address only to a player id it has just created (PlayerBook lines 965-967).

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 100 (0x136a93725c13e6c99c95a73454e34221a49b40fc), which has no code and has sent 147 transactions, it succeeds. The player's vaults: 0.1199 ETH.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
