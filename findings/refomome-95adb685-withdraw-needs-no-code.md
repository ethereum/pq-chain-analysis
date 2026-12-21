---
id: refomome-95adb685-withdraw-needs-no-code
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
  address: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  name: "ReFoMoMe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95adb68504fd5d51139b7e30aa4e96d8badedeb6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4820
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
  source: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  file: "ReFoMoMe.sol"
  line: 214
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  file: "ReFoMoMe.sol"
  line: 215
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  file: "ReFoMoMe.sol"
  lines:
  - 489
  - 491
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  file: "ReFoMoMe.sol"
  line: 521
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  file: "ReFoMoMe.sol"
  line: 550
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  has: "a165627a7a72305820f495d52f627e0a6fa74471f27b7b94e7dcd40f2db8cfc8447fe5f2ee64cc3d4f0029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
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
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  data: "0x3ccfd60b"
  from: "0x28f02edeb041802e4f93226276fcdb3b71d3a862"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-with-code
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  data: "0x3ccfd60b"
  from: "0x28f02edeb041802e4f93226276fcdb3b71d3a862"
  override:
    "0x28f02edeb041802e4f93226276fcdb3b71d3a862":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "withdraw called from the same player, given one byte of code by a state override, reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x28f02edeb041802e4f93226276fcdb3b71d3a862"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x28f02edeb041802e4f93226276fcdb3b71d3a862"
  is: 166
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x28f02edeb041802e4f93226276fcdb3b71d3a862"
  is: 10
  says: "the address is player 10 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 0
  - 633043942735168409
  says: "player 10 has 0.6330 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  data: "0x3ccfd60b"
  from: "0x5cb87df0834cd82297c63ef075421401995914ae"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 71, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x5cb87df0834cd82297c63ef075421401995914ae"
  is: "delegation"
  says: "player 71's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x5cb87df0834cd82297c63ef075421401995914ae"
  is: 71
  says: "the delegated address is player 71"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x95adb68504fd5d51139b7e30aa4e96d8badedeb6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 71
  is:
  - 0
  - 5355083714302524
  - 0
  says: "player 71 has 0.0054 ETH in its vaults"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at 26,653,800: isHuman gates on extcodesize(msg.sender), not tx.origin. withdraw is the only vault payout. WETH reverts, player 10 succeeds; delegated player 71 (23-byte code) is refused with its vault intact."
  claims: "270ef29b712b3d85c0e8838dc0f3ed3919cd12c38406b5f60b45084fb5bcb972"
related: []
---

## What happens

ReFoMoMe is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x95adb68504fd5d51139b7e30aa4e96d8badedeb6#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 10](https://etherscan.io/address/0x28f02edeb041802e4f93226276fcdb3b71d3a862), holding 0.6330 ETH, succeeds.
- [Player 71](https://etherscan.io/address/0x5cb87df0834cd82297c63ef075421401995914ae), whose account already holds an EIP-7702 delegation, is refused today with 0.0054 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (lines 489-491) carries isHuman, which reads extcodesize of the caller (lines 214-215) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 521 and 550). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 10 (0x28f02edeb041802e4f93226276fcdb3b71d3a862), which has no code and has sent 166 transactions, it succeeds. Its vaults: 0.6330 ETH. Player 71 (0x5cb87df0834cd82297c63ef075421401995914ae) already holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and is refused today with 0.0054 ETH in its vaults; 1 delegated players with a balance in all.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.
- Second reading, same block: isHuman reads extcodesize of msg.sender, and no line reads tx.origin. withdraw is the only function that sends a player's vaults; the other ETH sends pay the admin's fees (lines 1255, 1358). The PlayerBook has no verified source; its runtime code has a subset of the function selectors of the verified PlayerBook at 0x8727455a941d4f95e20a4c76ec3aef019fe73811. Player 10 given one byte of code (a state override) is refused with "sorry humans only".
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 96 players, 52 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS3, Claude; #3741): the gate reads the caller's code, not tx.origin; listed the other ETH sends; added the player-with-code check.
