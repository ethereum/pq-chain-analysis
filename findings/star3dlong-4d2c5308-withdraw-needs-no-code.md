---
id: star3dlong-4d2c5308-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  name: "Star3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10130
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 273
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 274
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  lines:
  - 558
  - 560
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 590
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 618
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  has: "a165627a7a723058202a2af0a428520c8802942e41af26ac3c5984d3da44e59f63e6075ed55b2b97f40029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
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
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  data: "0x3ccfd60b"
  from: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 314
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 49
  says: "the address is player 49 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 49
  is:
  - 3277481212208532156
  - 2131434040267585
  - 0
  says: "player 49 has 3.2796 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  data: "0x3ccfd60b"
  from: "0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 62, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8"
  is: "delegation"
  says: "player 62's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8"
  is: 62
  says: "the delegated address is player 62"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 62
  is:
  - 0
  - 307861352671354
  - 0
  says: "player 62 has 0.0003 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1249
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none"
  for:
  - notes
- id: pid-addr
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1258
  has: "plyr_[_pID].addr = msg.sender;"
  says: "the new id gets the caller's address"
  for:
  - notes
- id: com-pot
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1332
  has: "uint256 _com = (_pot / 50);"
  says: "when a round ends, 2% of the pot is the developer's"
  for:
  - whose
  - notes
- id: com-send
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1350
  has: "devAddress.transfer(_com);"
  says: "the round's developer share goes to an address fixed in the code"
  for:
  - whose
  - notes
- id: dev-address
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1349
  has: "address devAddress = 0xD9361fF1cce8EA98d7c58719B20a425FDCE6E50F;"
  says: "the developer address is fixed in the code"
  for:
  - notes
- id: send-767
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 767
  has: "affAddreess.transfer(msg.value);"
  says: "a name fee goes to an address fixed in the code"
  for:
  - notes
- id: send-1433
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1433
  has: "affAddreess.transfer(_aff);"
  says: "an unclaimed affiliate share goes to an address fixed in the code"
  for:
  - notes
- id: send-1462
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1462
  has: "devAddress.transfer(_dev);"
  says: "each buy sends the developer its fee"
  for:
  - notes
- id: activate
  source: "0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a"
  file: "Star3Dlong.sol"
  line: 1562
  has: "function activate()"
  says: "activate starts the game"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (Star3Dlong.sol 273-274) gates withdraw, the only payout to a player (590, 618); other sends go to fixed addresses; ids are written only when new (1212-1215, 1249-1258); node calls agree"
  claims: "f1801b3d0190a33c59947eafc90241fd42a2c8818623a89e6346349c27dd3141"
related: []
---

## What happens

This game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x4d2c5308f1d9b42bdc398d215713bbc9e0738a0a#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 49](https://etherscan.io/address/0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), with no code, can withdraw 3.2796 ETH.
- [Player 62](https://etherscan.io/address/0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8), whose account holds an EIP-7702 delegation, is refused today with 0.0003 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (Star3Dlong.sol lines 558-560) carries isActivated and isHuman. isHuman reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 273-274). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 590 and 618). The game registers players itself, with no PlayerBook: determinePID gives a caller without an id a new one and writes the caller's address to it (lines 1249 and 1258), so an id keeps the address it was created for. The other sends of ETH pay addresses fixed in the code: name fees and unclaimed affiliate shares (lines 767, 1433), the developer's fee on each buy (line 1462), and 2% of the pot to the developer when a round ends (lines 1332, 1349-1350). activate (line 1562) starts the game. That round-end share makes part of what the game holds the operator's.

### Checks

- At block 26,653,800: activated_ is true; withdraw from WETH (a contract) reverts with "sorry humans only"; from player 49 (0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), which has no code and has sent 314 transactions, it succeeds. Its vaults: 3.2796 ETH. Player 62 (0x683da9df7377d3ffbfa7e2d7713c88f74e5e9bd8) holds an EIP-7702 delegation and is refused today with 0.0003 ETH in its vaults.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3557: confirmed.
