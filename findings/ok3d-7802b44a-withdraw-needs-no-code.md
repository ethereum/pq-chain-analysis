---
id: ok3d-7802b44a-withdraw-needs-no-code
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
  address: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  name: "OK3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 8321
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
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 232
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 233
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  lines:
  - 519
  - 521
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 551
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 580
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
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
  call: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  data: "0x3ccfd60b"
  from: "0xd542129de1911fb425398a8dd3ed2386f56945a3"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xd542129de1911fb425398a8dd3ed2386f56945a3"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd542129de1911fb425398a8dd3ed2386f56945a3"
  is: 12
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd542129de1911fb425398a8dd3ed2386f56945a3"
  is: 52
  says: "the address is player 52 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 52
  is:
  - 114397632361530239
  - 405691727662849240
  - 100058664731044384
  says: "player 52 has 0.6201 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1182
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1191
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1146
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 138
  has: "0x30fc55Fd357A4B3eD86aE6a8795C473b136C50C7"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x30fc55fd357a4b3ed86ae6a8795c473b136c50c7"
  file: "PlayerBook.sol"
  line: 420
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x30fc55fd357a4b3ed86ae6a8795c473b136c50c7"
  file: "PlayerBook.sol"
  line: 424
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1285
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1285
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1390
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1390
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1426
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1426
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 144
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d"
  file: "OK3D.sol"
  line: 1266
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (OK3D.sol 232-233) gates withdraw (519), the only payout to a player (551, 580); other sends go to operator addresses; ids keep their address (1182, 1146); node calls agree"
  claims: "c1661678961a1166f863eaeebe278f6108c34708cc4bb113ec10c1c8f8a9f5e9"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x7802b44acc5f37b4843d10f7c4eaec1c36bc7d2d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 52](https://etherscan.io/address/0xd542129de1911fb425398a8dd3ed2386f56945a3), holding 0.6201 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (OK3D.sol lines 519-521) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 232-233). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 551 and 580). A player's address comes from the PlayerBook at 0x30fc55fd357a4b3ed86ae6a8795c473b136c50c7, a constant of the code (line 138). The game writes it itself only for a caller new to the game (lines 1182 and 1191); otherwise only the PlayerBook may set it (line 1146). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 420 and 424), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1285, 1390 and 1426), pay admin only (admin is set at line 144). When a round ends, a share of the pot goes to the operator (lines 1266 and 1285), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 52 (0xd542129de1911fb425398a8dd3ed2386f56945a3), which has no code and has sent 12 transactions, it succeeds. Its vaults: 0.6201 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
