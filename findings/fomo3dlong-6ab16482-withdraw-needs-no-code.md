---
id: fomo3dlong-6ab16482-withdraw-needs-no-code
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
  address: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 704
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 271
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 272
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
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
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 591
  has: "plyr_[_pID].addr.transfer(_eth < address(this).balance ? _eth : address(this).balance);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 620
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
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
  call: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  data: "0x3ccfd60b"
  from: "0x776b4f0ff9857f764873db4913129f88494a9a12"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x776b4f0ff9857f764873db4913129f88494a9a12"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x776b4f0ff9857f764873db4913129f88494a9a12"
  is: 674
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x776b4f0ff9857f764873db4913129f88494a9a12"
  is: 17
  says: "the address is player 17 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 17
  is:
  - 0
  - 137580083056258449
  - 0
  says: "player 17 has 0.1376 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 1170
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 1179
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 1134
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 186
  has: "0x2Ddad27212769D5C87cba9112c6C232628F545bc"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x2ddad27212769d5c87cba9112c6c232628f545bc"
  file: "PlayerBook.sol"
  line: 362
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x2ddad27212769d5c87cba9112c6c232628f545bc"
  file: "PlayerBook.sol"
  line: 366
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pot-kept
  source: "0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d"
  file: "FoMo3Dlong.sol"
  line: 1254
  has: "uint256 _com = 0"
  says: "when a round ends, the community share stays in the game instead of going to the operator"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 271-272) gates withdraw (558), the only payout to a player (591, 620); withdraw is the only function that sends ETH; ids keep their address (1170, 1134); node calls agree"
  claims: "7a34ac12ba52dc6898c4bf3f16deed655fa5e37373430011448f88147876cf96"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x6ab16482010915d89c6a9e2fdd60176eb4c01f1d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 17](https://etherscan.io/address/0x776b4f0ff9857f764873db4913129f88494a9a12), holding 0.1376 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 558-560) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 271-272). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 591 and 620). A player's address comes from the PlayerBook at 0x2ddad27212769d5c87cba9112c6c232628f545bc, a constant of the code (line 186). The game writes it itself only for a caller new to the game (lines 1170 and 1179); otherwise only the PlayerBook may set it (line 1134). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 362 and 366), so an id keeps the address it was created for. withdraw is the only function that sends ETH. When a round ends, no share of the pot goes to the operator (line 1254); the game sends no fee out at all, so what it holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 17 (0x776b4f0ff9857f764873db4913129f88494a9a12), which has no code and has sent 674 transactions, it succeeds. Its vaults: 0.1376 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
