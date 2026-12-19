---
id: fomosuper-8c74f1ed-withdraw-needs-no-code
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
  address: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  name: "FomoSuper"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c74f1ed536e79de5cb225f035bc989ae84493f7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2871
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
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 222
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 223
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  lines:
  - 509
  - 511
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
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
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  data: "0x3ccfd60b"
  from: "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x62059221607407c9674bcb2f3dd71730d3eb5311"
  is: 60
  says: "the address is player 60 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 60
  is:
  - 0
  - 574390757939065331
  - 0
  says: "player 60 has 0.5744 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  data: "0x3ccfd60b"
  from: "0xbeba63e30db39ba37e412af1fb932fc9287997e3"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 29, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xbeba63e30db39ba37e412af1fb932fc9287997e3"
  is: "delegation"
  says: "player 29's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbeba63e30db39ba37e412af1fb932fc9287997e3"
  is: 29
  says: "the delegated address is player 29"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 29
  is:
  - 0
  - 62728484187394
  - 0
  says: "player 29 has 0.0000627285 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1172
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1181
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1136
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 128
  has: "0xB2b3d6feAE1AB2af4a07Cf4C047D69aa01D809Aa"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xb2b3d6feae1ab2af4a07cf4c047d69aa01d809aa"
  file: "PlayerBook.sol"
  line: 419
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xb2b3d6feae1ab2af4a07cf4c047d69aa01d809aa"
  file: "PlayerBook.sol"
  line: 423
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1275
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1275
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1380
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1380
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1412
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1412
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 134
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x8c74f1ed536e79de5cb225f035bc989ae84493f7"
  file: "FomoSuper.sol"
  line: 1256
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FomoSuper.sol 222-223) gates withdraw (509), the only payout to a player (541, 570); other sends go to operator addresses; ids keep their address (1172, 1136); node calls agree"
  claims: "24cf30a82c7ee6a4235ae7e0c536ebd1d4ecdcbac4a5392e0196812ceab69055"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8c74f1ed536e79de5cb225f035bc989ae84493f7#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 60](https://etherscan.io/address/0x62059221607407c9674bcb2f3dd71730d3eb5311), holding 0.5744 ETH, succeeds.
- [Player 29](https://etherscan.io/address/0xbeba63e30db39ba37e412af1fb932fc9287997e3), whose account already holds an EIP-7702 delegation, is refused today with 0.0000627285 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FomoSuper.sol lines 509-511) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 222-223). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 541 and 570). A player's address comes from the PlayerBook at 0xb2b3d6feae1ab2af4a07cf4c047d69aa01d809aa, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1172 and 1181); otherwise only the PlayerBook may set it (line 1136). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 419 and 423), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1275, 1380 and 1412), pay admin only (admin is set at line 134). When a round ends, a share of the pot goes to the operator (lines 1256 and 1275), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 60 (0x62059221607407c9674bcb2f3dd71730d3eb5311), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.5744 ETH. Player 29 (0xbeba63e30db39ba37e412af1fb932fc9287997e3) holds an EIP-7702 delegation and is refused today with 0.0000627285 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
