---
id: f3dultra-0b5da756-withdraw-needs-no-code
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
  address: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  name: "F3Dultra"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b5da756938e334c97ce20715e32a4a8fea12ba9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1895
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
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 219
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 220
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  lines:
  - 506
  - 508
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 538
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 567
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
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
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  data: "0x3ccfd60b"
  from: "0x57eecf42ef7ee4fcd8658f831f5b4d996f5ecb0f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x57eecf42ef7ee4fcd8658f831f5b4d996f5ecb0f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x57eecf42ef7ee4fcd8658f831f5b4d996f5ecb0f"
  is: 283
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x57eecf42ef7ee4fcd8658f831f5b4d996f5ecb0f"
  is: 231
  says: "the address is player 231 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 231
  is:
  - 0
  - 209955429200251219
  - 0
  says: "player 231 has 0.2100 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  data: "0x3ccfd60b"
  from: "0x942ffc52cfd75b5ecf517cf4ff2238107d3122be"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 160, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x942ffc52cfd75b5ecf517cf4ff2238107d3122be"
  is: "delegation"
  says: "player 160's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x942ffc52cfd75b5ecf517cf4ff2238107d3122be"
  is: 160
  says: "the delegated address is player 160"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 160
  is:
  - 0
  - 593055277434026363
  - 0
  says: "player 160 has 0.5931 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1169
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1178
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1133
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 128
  has: "0x00ba0f428d3cbe8804c4f068ec1a96e2c6b7771f83"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xba0f428d3cbe8804c4f068ec1a96e2c6b7771f83"
  file: "PlayerBook.sol"
  line: 369
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xba0f428d3cbe8804c4f068ec1a96e2c6b7771f83"
  file: "PlayerBook.sol"
  line: 373
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1272
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1272
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1377
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1377
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1409
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1409
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 134
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x0b5da756938e334c97ce20715e32a4a8fea12ba9"
  file: "F3Dultra.sol"
  line: 1253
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (F3Dultra.sol 219-220) gates withdraw (506-508), the only payout to a player (538, 567); other sends pay admin (1272, 1377, 1409); ids keep their address (1169, 1133); node calls agree"
  claims: "044cc9f3e208f2ccfbb7d4f9520a64229b0346bbb8882709c3f760573d8d3705"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x0b5da756938e334c97ce20715e32a4a8fea12ba9#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 231](https://etherscan.io/address/0x57eecf42ef7ee4fcd8658f831f5b4d996f5ecb0f), holding 0.2100 ETH, succeeds.
- [Player 160](https://etherscan.io/address/0x942ffc52cfd75b5ecf517cf4ff2238107d3122be), whose account already holds an EIP-7702 delegation, is refused today with 0.5931 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (F3Dultra.sol lines 506-508) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 219-220). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 538 and 567). A player's address comes from PlayerBook at 0xba0f428d3cbe8804c4f068ec1a96e2c6b7771f83, a constant of the code, written with two leading zeros (line 128). The game writes it itself only for a caller new to the game (lines 1169 and 1178); otherwise only PlayerBook may set it (line 1133). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 369 and 373), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1272, 1377 and 1409), pay admin only (admin is set at line 134). When a round ends, a share of the pot goes to the operator (lines 1253 and 1272), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 231 (0x57eecf42ef7ee4fcd8658f831f5b4d996f5ecb0f), which has no code and has sent 283 transactions, it succeeds. Its vaults: 0.2100 ETH. Player 160 (0x942ffc52cfd75b5ecf517cf4ff2238107d3122be) holds an EIP-7702 delegation and is refused today with 0.5931 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
