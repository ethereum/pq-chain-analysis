---
id: pohmo4d-c65d85f7-withdraw-needs-no-code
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
  address: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  name: "PoHMO4D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1246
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
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 207
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 208
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  lines:
  - 494
  - 496
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 526
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 555
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  has: "a165627a7a72305820aae9253af4473faa627ef9f428bfec154b316789e9dd0a9baca6136cf50357150029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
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
  call: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  data: "0x3ccfd60b"
  from: "0xa436109c6941f8f66c4e84b8868497c8d45158cd"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa436109c6941f8f66c4e84b8868497c8d45158cd"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa436109c6941f8f66c4e84b8868497c8d45158cd"
  is: 22
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa436109c6941f8f66c4e84b8868497c8d45158cd"
  is: 75
  says: "the address is player 75 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 75
  is:
  - 0
  - 15443127929345151
  - 0
  says: "player 75 has 0.0154 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1157
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1166
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1121
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 124
  has: "0x1d7D82B8202CF554b6378759d2e46E9e18494E6a"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x1d7d82b8202cf554b6378759d2e46e9e18494e6a"
  file: "PlayerBook.sol"
  line: 415
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x1d7d82b8202cf554b6378759d2e46e9e18494e6a"
  file: "PlayerBook.sol"
  line: 419
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1260
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1260
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1262
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1262
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1367
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1367
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1399
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1399
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 126
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1"
  file: "PoHMO4D.sol"
  line: 1241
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
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (PoHMO4D.sol 207-208) gates withdraw (494), the only payout to a player (526, 555); other sends go to operator addresses; ids keep their address (1157, 1121); node calls agree"
  claims: "1f376318d0f4c64a11ef708e5e42967fced93d76b1f2460b6333ff0b9366e1e1"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xc65d85f7bda97015c0fe23b8cdca3c5567a526a1#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 75](https://etherscan.io/address/0xa436109c6941f8f66c4e84b8868497c8d45158cd), holding 0.0154 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (PoHMO4D.sol lines 494-496) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 207-208). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 526 and 555). A player's address comes from the PlayerBook at 0x1d7d82b8202cf554b6378759d2e46e9e18494e6a, a constant of the code (line 124). The game writes it itself only for a caller new to the game (lines 1157 and 1166); otherwise only the PlayerBook may set it (line 1121). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 415 and 419), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1260, 1262, 1367 and 1399), pay admin only (admin is set at line 126). When a round ends, a share of the pot goes to the operator (lines 1241 and 1260), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 75 (0xa436109c6941f8f66c4e84b8868497c8d45158cd), which has no code and has sent 22 transactions, it succeeds. Its vaults: 0.0154 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
