---
id: heaven3d-51f835d5-withdraw-needs-no-code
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
  address: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  name: "Heaven3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51f835d5671dece76c3fd11d648d1da00f8aa206#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 281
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
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 243
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 244
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  lines:
  - 548
  - 550
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 577
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 614
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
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
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  data: "0x3ccfd60b"
  from: "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: 165
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21"
  is: 15
  says: "the address is player 15 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 15
  is:
  - 96681862074541340
  - 0
  - 0
  says: "player 15 has 0.0967 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  data: "0x3ccfd60b"
  from: "0xb74d5f0a81ce99ac1857133e489bc2b4954935ff"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 11, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xb74d5f0a81ce99ac1857133e489bc2b4954935ff"
  is: "delegation"
  says: "player 11's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb74d5f0a81ce99ac1857133e489bc2b4954935ff"
  is: 11
  says: "the delegated address is player 11"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 11
  is:
  - 7680000000000
  - 1064305393616160
  - 0
  says: "player 11 has 0.0011 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: no-next-round
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  lines:
  - 537
  - 541
  has: "noMoreNextRound_ = _noMoreNextRound;"
  says: "only the owner sets noMoreNextRound_"
  for:
  - notes
- id: no-next-round-pay
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  lines:
  - 1330
  - 1332
  has: "owner.transfer(_res);"
  says: "with that flag, the pot left for the next round goes to the owner at the round's end"
  for:
  - notes
- id: pid-new
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1232
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1241
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1196
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 219
  has: "PlayerBook = PlayerBookInterface(_PlayerBookSCaddress)"
  says: "the constructor sets the PlayerBook"
  for:
  - notes
- id: book-read
  call: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  fn: "PlayerBook()(address)"
  is: "0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf"
  says: "the PlayerBook the game uses at the block"
  for:
  - notes
- id: book-new
  source: "0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf"
  file: "PlayerBook.sol"
  line: 421
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf"
  file: "PlayerBook.sol"
  line: 425
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1321
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1321
  has: "TeamDreamHub_.deposit.value(_com)();"
  says: "endRound sends ETH to TeamDreamHub_"
  for:
  - whose
  - notes
- id: send-1332
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1332
  has: "owner.transfer(_res);"
  says: "endRound sends ETH to owner"
  for:
  - notes
- id: send-1496
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1496
  has: "TeamDreamHub_.deposit.value(_com)();"
  says: "distributeExternal sends ETH to TeamDreamHub_"
  for:
  - notes
- id: decl-teamdreamhub
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 218
  has: "TeamDreamHub_ = TeamDreamHubInterface(_TeamDreamHubSCaddress)"
  says: "TeamDreamHub_ is set here (in constructor)"
  for:
  - notes
- id: decl-owner
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 216
  has: "owner = msg.sender"
  says: "owner is set here (in constructor)"
  for:
  - notes
- id: com-pot
  source: "0x51f835d5671dece76c3fd11d648d1da00f8aa206"
  file: "Heaven3D.sol"
  line: 1316
  has: "uint256 _com = (_pot.mul(10)) / 100; // for community"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (Heaven3D.sol 243-244) gates withdraw, the only payout to a player (577, 614); other sends go to operator addresses; ids keep their address (1232, 1196); the PlayerBook is set once by the constructor; node calls agree"
  claims: "9ae6384140daf4b36c450d036dc65b2eb01425f046d9a4bc55a670d9083027ab"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x51f835d5671dece76c3fd11d648d1da00f8aa206#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 15](https://etherscan.io/address/0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21), holding 0.0967 ETH, succeeds.
- [Player 11](https://etherscan.io/address/0xb74d5f0a81ce99ac1857133e489bc2b4954935ff), whose account already holds an EIP-7702 delegation, is refused today with 0.0011 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (Heaven3D.sol lines 548-550) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 243-244). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 577 and 614). A player's address comes from PlayerBook at 0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf, set by the constructor (line 219). The game writes it itself only for a caller new to the game (lines 1232 and 1241); otherwise only PlayerBook may set it (line 1196). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 421 and 425), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1321, 1332 and 1496), pay TeamDreamHub_ and owner only (TeamDreamHub_ is set at line 218, in constructor; owner is set at line 216, in constructor). When a round ends, a share of the pot goes to the operator (lines 1316 and 1321), so part of what the game holds is the operator's. The owner may set noMoreNextRound_ (lines 537-541); then the pot left for the next round goes to the owner when a round ends (lines 1330-1332), which leaves players' vaults untouched. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 15 (0x8e2e5ece3b1f6f33851d62130ea90cf5bf523c21), which has no code and has sent 165 transactions, it succeeds. Its vaults: 0.0967 ETH. Player 11 (0xb74d5f0a81ce99ac1857133e489bc2b4954935ff) holds an EIP-7702 delegation and is refused today with 0.0011 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
