---
id: fomo3dlong-2ece5039-withdraw-needs-no-code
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
  address: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2ece5039059742e7b6efe2676b5d40392adc4b61#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0b5f3c59c7890906c6f9b0ab3e9a55c338dccfac"
value:
  usd: 0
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
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 543
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 544
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  lines:
  - 836
  - 838
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 868
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 897
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  has: "a165627a7a72305820ab0c43e2b5f479dcbb881e2556b029dd9a4df72cd84962aac60ffd3853dc49e20029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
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
  call: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  data: "0x3ccfd60b"
  from: "0x00f8728d669c6797a52b244ff55bd633f873e6fb"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x00f8728d669c6797a52b244ff55bd633f873e6fb"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x00f8728d669c6797a52b244ff55bd633f873e6fb"
  is: 75
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x00f8728d669c6797a52b244ff55bd633f873e6fb"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 78750004101562
  - 0
  says: "player 3 has 0.00007875 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 481
  has: "playerBook = _playerBook"
  says: "the owner's one-shot setter sets the PlayerBook"
  for:
  - notes
- id: book-read
  call: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  fn: "playerBook()(address)"
  is: "0x07390aa5de17e78a5a1e42b3f01ddb37dd4e054e"
  says: "the PlayerBook the game uses at the block"
  for:
  - notes
- id: book-only
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1464
  has: "msg.sender == address(playerBook)"
  says: "only playerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x07390aa5de17e78a5a1e42b3f01ddb37dd4e054e"
  file: "PlayerBook.sol"
  line: 998
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x07390aa5de17e78a5a1e42b3f01ddb37dd4e054e"
  file: "PlayerBook.sol"
  line: 1002
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1500
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1509
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1602
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1602
  has: "address(Jekyll_Island_Inc).send(_com))"
  says: "endRound sends ETH to address(Jekyll_Island_Inc)"
  for:
  - whose
  - notes
- id: send-1619
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1619
  has: "Divies.transfer(_p3d);"
  says: "endRound sends ETH to Divies"
  for:
  - notes
- id: send-1716
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1716
  has: "address(Jekyll_Island_Inc).send(_com))"
  says: "distributeExternal sends ETH to address(Jekyll_Island_Inc)"
  for:
  - notes
- id: send-1730
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1730
  has: "otherF3D_.transfer(_long);"
  says: "distributeExternal sends ETH to otherF3D_"
  for:
  - notes
- id: send-1749
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1749
  has: "Divies.transfer(_p3d);"
  says: "distributeExternal sends ETH to Divies"
  for:
  - notes
- id: decl-divies
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1908
  has: "Divies = msg.sender"
  says: "Divies is set here (in activate)"
  for:
  - notes
- id: decl-otherf3d
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1907
  has: "otherF3D_ = msg.sender"
  says: "otherF3D_ is set here (in activate)"
  for:
  - notes
- id: com-pot
  source: "0x2ece5039059742e7b6efe2676b5d40392adc4b61"
  file: "FoMo3Dlong.sol"
  line: 1584
  has: "uint256 _com = (_pot / 50)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dlong.sol lines 543-544) gates withdraw (836-838), the only player payout (lines 868 and 897); every other send pays the operator's addresses only. The PlayerBook is read from the game at the block (playerBook()(address)). The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "ebbf0c431dcc9071b9019c0dc6b5c49b3e6c7358cba0969008ee0c3b9c68feca"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x2ece5039059742e7b6efe2676b5d40392adc4b61#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0x00f8728d669c6797a52b244ff55bd633f873e6fb), holding 0.00007875 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 836 and 838) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 543-544). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 868 and 897). A player's address comes from playerBook at 0x07390aa5de17e78a5a1e42b3f01ddb37dd4e054e, read from the game at the block. The game writes it itself only for a caller new to the game (lines 1500 and 1509); otherwise only playerBook may set it (line 1464). playerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 998 and 1002), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1602, 1619, 1716, 1730 and 1749), pay Divies and address(Jekyll_Island_Inc) and otherF3D_ only (Divies is set at line 1908, in activate; otherF3D_ is set at line 1907, in activate). When a round ends, a share of the pot goes to the operator (lines 1584 and 1602), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0x00f8728d669c6797a52b244ff55bd633f873e6fb), which has no code and has sent 75 transactions, it succeeds. Its vaults: 0.00007875 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
